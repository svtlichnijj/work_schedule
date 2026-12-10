import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:work_schedule/src/app/app_routes.dart';
import 'package:work_schedule/src/features/client/domain/entities/client.dart';
import 'package:work_schedule/src/features/client/domain/entities/client_contact.dart';
import 'package:work_schedule/src/features/client/domain/validation/client_validator.dart';
import 'package:work_schedule/src/features/client/presentation/client_form/client_form_controller.dart';

class _ContactDraft {
  ClientContactType type;
  final TextEditingController controller;
  final Key key = UniqueKey();

  _ContactDraft({this.type = ClientContactType.telegram, String value = ''})
    : controller = TextEditingController(text: value);
}

class ClientFormWidget extends ConsumerStatefulWidget {
  final Client? initial;

  const ClientFormWidget({super.key, this.initial});

  @override
  ConsumerState<ClientFormWidget> createState() => _ClientFormState();
}

class _ClientFormState extends ConsumerState<ClientFormWidget> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _surname;
  late bool _isActive;
  late final TextEditingController _phoneNumber;
  late final TextEditingController _notes;
  late final List<_ContactDraft> _contacts;

  bool get _isEditing => widget.initial != null && !widget.initial!.isNew;

  @override
  void initState() {
    super.initState();
    final c = widget.initial;
    _name = TextEditingController(text: c?.name ?? '');
    _surname = TextEditingController(text: c?.surname ?? '');
    _isActive = c?.isActive ?? true;
    _phoneNumber = TextEditingController(text: c?.phoneNumber ?? '');
    _notes = TextEditingController(text: c?.notes ?? '');
    _contacts = [
      for (final x in c?.contacts ?? const <ClientContact>[])
        _ContactDraft(type: x.type, value: x.value),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final submit = ref.watch(clientFormControllerProvider);
    final saving = submit.isLoading;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit client' : 'New client'),
        actions: [
          TextButton(
            onPressed: saving ? null : _save,
            child: saving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Row(
                    children: [
                      Icon(Icons.save),
                      SizedBox(width: 8),
                      Text('Save'),
                    ],
                  ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _name,
              enabled: !saving,
              decoration: const InputDecoration(labelText: 'Name'),
              validator: ClientValidator.name,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _surname,
              enabled: !saving,
              decoration: const InputDecoration(
                labelText: 'Surname (optional)',
              ),
              validator: ClientValidator.surname,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _phoneNumber,
              enabled: !saving,
              keyboardType: TextInputType.phone,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Phone (digits only, optional)',
              ),
              validator: ClientValidator.phoneNumber,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _notes,
              enabled: !saving,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Notes (optional)'),
              validator: ClientValidator.notes,
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Active'),
              value: _isActive,
              onChanged: saving ? null : (v) => setState(() => _isActive = v),
            ),
            const SizedBox(height: 8),
            Text('Contacts', style: Theme.of(context).textTheme.titleMedium),
            for (final d in _contacts)
              Row(
                key: d.key,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DropdownButton<ClientContactType>(
                    value: d.type,
                    items: [
                      for (final t in ClientContactType.values)
                        DropdownMenuItem(value: t, child: Text(_label(t))),
                    ],
                    onChanged: saving
                        ? null
                        : (t) => setState(() => d.type = t ?? d.type),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: d.controller,
                      enabled: !saving,
                      validator: (v) => ClientValidator.contactValue(d.type, v),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: saving ? null : () => _removeContact(d),
                  ),
                ],
              ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: saving
                    ? null
                    : () => setState(() => _contacts.add(_ContactDraft())),
                icon: const Icon(Icons.add),
                label: const Text('Add contact'),
              ),
            ),
            if (submit.hasError) ...[
              const SizedBox(height: 8),
              Text(
                ClientValidator.describe(
                  submit.error!,
                  fallback: ClientValidator.saveFailed,
                ),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final client = (widget.initial ?? const Client(name: '')).copyWith(
      name: _name.text.trim(),
      surname: _nullIfEmpty(_surname.text),
      phoneNumber: _phoneNumber.text,
      notes: _nullIfEmpty(_notes.text),
      isActive: _isActive,
      contacts: _contacts.isNotEmpty
          ? [
              for (final d in _contacts)
                ClientContact(type: d.type, value: d.controller.text.trim()),
            ]
          : null,
    );

    final ok = await ref
        .read(clientFormControllerProvider.notifier)
        .submit(client);
    if (ok && mounted) context.popOrGo(AppRoutes.assets);
  }

  String? _nullIfEmpty(String s) => s.trim().isEmpty ? null : s.trim();

  String _label(ClientContactType t) => switch (t) {
    ClientContactType.email => 'Email',
    ClientContactType.telegram => 'Telegram',
    ClientContactType.instagram => 'Instagram',
    ClientContactType.viber => 'Viber',
    ClientContactType.whatsapp => 'WhatsApp',
    ClientContactType.facebook => 'Facebook',
    ClientContactType.other => 'Other',
  };

  void _removeContact(_ContactDraft d) {
    setState(() => _contacts.remove(d));
    WidgetsBinding.instance.addPostFrameCallback((_) => d.controller.dispose());
  }

  @override
  void dispose() {
    _name.dispose();
    _surname.dispose();
    _phoneNumber.dispose();
    _notes.dispose();
    for (final d in _contacts) {
      d.controller.dispose();
    }
    super.dispose();
  }
}
