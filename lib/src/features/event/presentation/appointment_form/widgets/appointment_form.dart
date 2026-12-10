import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:work_schedule/src/app/app_routes.dart';
import 'package:work_schedule/src/features/event/application/appointment_lookup_providers.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment_status.dart';
import 'package:work_schedule/src/features/event/domain/validation/appointment_validator.dart';
import 'package:work_schedule/src/features/event/presentation/appointment_form/appointment_form_controller.dart';
import 'package:work_schedule/src/features/event/presentation/widgets/id_picker.dart';
import 'package:work_schedule/src/features/event/read_models/appointment_lookups.dart';

class AppointmentForm extends ConsumerStatefulWidget {
  final Appointment? initial;
  final DateTime? start;
  final int? employeeId;
  final int? clientId;
  final int? roomId;

  const AppointmentForm({
    super.key,
    this.initial,
    this.start,
    this.employeeId,
    this.clientId,
    this.roomId,
  });

  @override
  ConsumerState<AppointmentForm> createState() => _AppointmentFormState();
}

class _AppointmentFormState extends ConsumerState<AppointmentForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _notes;
  late DateTime _start;
  int? _employeeId;
  int? _serviceId;
  int? _clientId;
  int? _roomId;

  bool get _isEditing => widget.initial != null && !widget.initial!.isNew;

  @override
  void initState() {
    super.initState();
    final a = widget.initial;
    _notes = TextEditingController(text: a?.notes ?? '');
    _start = a?.start ?? widget.start ?? _nextQuarterHour();
    _employeeId = a?.employeeId ?? widget.employeeId;
    _serviceId = a?.serviceId;
    _clientId = a?.clientId ?? widget.clientId;
    _roomId = a?.roomId ?? widget.roomId;
  }

  DateTime _nextQuarterHour() {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day, n.hour, (n.minute ~/ 15 + 1) * 15);
  }

  @override
  Widget build(BuildContext context) {
    final submit = ref.watch(appointmentFormControllerProvider);
    final saving = submit.isLoading;
    final lookups = ref.watch(appointmentLookupsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit appointment' : 'New appointment'),
        actions: [
          TextButton(
            onPressed: saving || !lookups.hasValue ? null : _save,
            child: saving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Save'),
          ),
        ],
      ),
      body: lookups.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (l) => _buildForm(l, saving, submit),
      ),
    );
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final lookups = ref.read(appointmentLookupsProvider).value;
    final service = lookups?.services[_serviceId];
    if (service == null) return;

    final base = widget.initial;
    final notes = _notes.text.trim();
    final appointment = Appointment(
      id: base?.id ?? Appointment.newId,
      employeeId: _employeeId!,
      serviceId: _serviceId!,
      clientId: _clientId!,
      roomId: _roomId!,
      start: _start,
      duration: service.duration,
      status: base?.status ?? AppointmentStatus.scheduled,
      notes: notes.isEmpty ? null : notes,
      deletedAt: base?.deletedAt,
    );

    final ok = await ref
        .read(appointmentFormControllerProvider.notifier)
        .submit(appointment);

    if (ok && mounted) context.popOrGo(AppRoutes.calendar);
  }

  Widget _buildForm(
    AppointmentLookups l,
    bool saving,
    AsyncValue<void> submit,
  ) {
    final service = l.services[_serviceId];
    final end = service == null ? null : _start.add(service.duration);

    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _picker(
            'Employee',
            l.employeeOptions(keep: _employeeId),
            _employeeId,
            saving,
            (v) => setState(() => _employeeId = v),
          ),
          const SizedBox(height: 16),
          _picker(
            'Service',
            l.serviceOptions(keep: _serviceId),
            _serviceId,
            saving,
            (v) => setState(() => _serviceId = v),
          ),
          const SizedBox(height: 16),
          _picker(
            'Client',
            l.clientOptions(keep: _clientId),
            _clientId,
            saving,
            (v) => setState(() => _clientId = v),
          ),
          const SizedBox(height: 16),
          _picker(
            'Room',
            l.roomOptions(keep: _roomId),
            _roomId,
            saving,
            (v) => setState(() => _roomId = v),
          ),
          const SizedBox(height: 16),
          _ScheduleRow(
            start: _start,
            end: end,
            enabled: !saving,
            onPickDate: _pickDate,
            onPickTime: _pickTime,
          ),
          TextFormField(
            controller: _notes,
            enabled: !saving,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'Notes (optional)'),
            validator: AppointmentValidator.notes,
          ),
          if (submit.hasError)
            Text(
              AppointmentValidator.describe(
                submit.error!,
                fallback: AppointmentValidator.saveFailed,
              ),
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
        ],
      ),
    );
  }

  Widget _picker(
    String label,
    Map<int, String> options,
    int? value,
    bool saving,
    ValueChanged<int?> onChanged,
  ) {
    return IdPickerField(
      label: label,
      options: options,
      initialValue: value,
      enabled: !saving,
      validator: AppointmentValidator.requiredId,
      onChanged: onChanged,
    );
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _start,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      locale: const Locale('uk', 'UA'),
    );
    if (d != null) {
      setState(
        () => _start = DateTime(
          d.year,
          d.month,
          d.day,
          _start.hour,
          _start.minute,
        ),
      );
    }
  }

  Future<void> _pickTime() async {
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_start),
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
          child: child!,
        );
      },
    );
    if (t != null) {
      setState(
        () => _start = DateTime(
          _start.year,
          _start.month,
          _start.day,
          t.hour,
          t.minute,
        ),
      );
    }
  }

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }
}

class _ScheduleRow extends StatelessWidget {
  final DateTime start;
  final DateTime? end;
  final bool enabled;
  final VoidCallback onPickDate;
  final VoidCallback onPickTime;

  const _ScheduleRow({
    required this.start,
    required this.end,
    required this.enabled,
    required this.onPickDate,
    required this.onPickTime,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 8,
      children: [
        Row(
          spacing: 12,
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: enabled ? onPickDate : null,
                icon: const Icon(Icons.calendar_today),
                label: Text(DateFormat('d MMM y').format(start)),
              ),
            ),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: enabled ? onPickTime : null,
                icon: const Icon(Icons.schedule),
                label: Text(DateFormat.Hm().format(start)),
              ),
            ),
          ],
        ),
        Text(
          end == null
              ? 'Select a service to see the end time'
              : 'Ends at ${DateFormat.Hm().format(end!)}',
        ),
      ],
    );
  }
}
