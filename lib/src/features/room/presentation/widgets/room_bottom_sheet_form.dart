import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:work_schedule/src/features/room/domain/entities/room.dart';
import 'package:work_schedule/src/features/room/domain/validation/room_validator.dart';
import 'package:work_schedule/src/features/room/presentation/room_form_controller.dart';

class RoomBottomSheetForm extends ConsumerStatefulWidget {
  final Room? room;

  const RoomBottomSheetForm({super.key, this.room});

  static Future<void> show(BuildContext context, {Room? room}) => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) => RoomBottomSheetForm(room: room),
  );

  @override
  ConsumerState<RoomBottomSheetForm> createState() => _RoomBottomSheetFormState();
}

class _RoomBottomSheetFormState extends ConsumerState<RoomBottomSheetForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _capacityController;
  late bool _isAvailable;

  bool get _isEditing => widget.room != null && !widget.room!.isNew;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.room?.name ?? '');
    _capacityController = TextEditingController(text: '${widget.room?.capacity ?? 1}');
    _isAvailable = widget.room?.isAvailable ?? true;
  }

  @override
  Widget build(BuildContext context) {
    final submit = ref.watch(roomFormControllerProvider);
    final saving = submit.isLoading;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, bottomInset + 16),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(_isEditing ? 'Edit Room' : 'Add New Room', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                enabled: !saving,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: RoomValidator.name,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _capacityController,
                enabled: !saving,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Capacity'),
                validator: RoomValidator.capacityFormField,
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: const Text('Is Available'),
                value: _isAvailable,
                onChanged: saving ? null : (val) => setState(() => _isAvailable = val),
              ),
              if (submit.hasError) ...[
                const SizedBox(height: 8),
                Text(
                  RoomValidator.describe(submit.error!, fallback: RoomValidator.saveFailed),
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
              const SizedBox(height: 24),
              saving
                  ? const ElevatedButton(
                      onPressed: null,
                      child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)),
                    )
                  : ElevatedButton(onPressed: _save, child: Text(_isEditing ? 'Save Changes' : 'Create')),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final name = _nameController.text.trim();
    final capacity = int.parse(_capacityController.text.trim());
    final room = _isEditing
        ? widget.room!.copyWith(name: name, capacity: capacity, isAvailable: _isAvailable)
        : Room(name: name, capacity: capacity, isAvailable: _isAvailable);

    final ok = await ref.read(roomFormControllerProvider.notifier).submit(room);
    if (ok && mounted) Navigator.pop(context);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _capacityController.dispose();
    super.dispose();
  }
}
