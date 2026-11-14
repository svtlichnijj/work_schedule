import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:work_schedule/src/features/event/application/appointment_lookup_providers.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/appointment_filter_controller.dart';
import 'package:work_schedule/src/features/event/presentation/widgets/id_picker.dart';

class AppointmentFilterBar extends ConsumerWidget {
  const AppointmentFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(appointmentFilterControllerProvider);
    final controller = ref.read(appointmentFilterControllerProvider.notifier);
    final lookups = ref.watch(appointmentLookupsProvider).value;

    Widget chip({
      required String label,
      required int? selectedId,
      required String? selectedName,
      required Map<int, String> Function() options,
      required ValueChanged<int?> onChanged,
    }) => InputChip(
      label: Text(selectedName ?? label),
      selected: selectedId != null,
      onPressed: lookups == null
          ? null
          : () async {
              final r = await showIdPicker(
                context,
                title: label,
                options: options(),
                selected: selectedId,
                allowAny: true,
              );
              if (r != null) onChanged(r.id);
            },
      onDeleted: selectedId == null ? null : () => onChanged(null),
    );

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        spacing: 8,
        children: [
          chip(
            label: 'Employee',
            selectedId: filter.employeeId,
            selectedName: lookups?.employees[filter.employeeId]?.name,
            options: () => lookups!.employeeOptions(keep: filter.employeeId),
            onChanged: controller.setEmployee,
          ),
          chip(
            label: 'Client',
            selectedId: filter.clientId,
            selectedName: lookups?.clients[filter.clientId]?.fullName,
            options: () => lookups!.clientOptions(keep: filter.clientId),
            onChanged: controller.setClient,
          ),
          chip(
            label: 'Room',
            selectedId: filter.roomId,
            selectedName: lookups?.rooms[filter.roomId]?.name,
            options: () => lookups!.roomOptions(keep: filter.roomId),
            onChanged: controller.setRoom,
          ),
          FilterChip(
            label: const Text('Show cancelled'),
            selected: filter.includeCancelled,
            onSelected: controller.setIncludeCancelled,
          ),
        ],
      ),
    );
  }
}
