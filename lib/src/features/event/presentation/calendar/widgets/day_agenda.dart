import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:work_schedule/src/features/event/application/appointment_lookup_providers.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment_status.dart';
import 'package:work_schedule/src/features/event/domain/services/schedule_calculator.dart';
import 'package:work_schedule/src/features/event/domain/validation/appointment_validator.dart';
import 'package:work_schedule/src/features/event/presentation/appointment_form/appointment_form_page.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/appointment_filter_controller.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/appointments_controller.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/calendar_controller.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/calendar_providers.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/widgets/appointment_tile.dart';

class DayAgenda extends ConsumerWidget {
  const DayAgenda({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(calendarControllerProvider.select((s) => s.selectedDay));
    final slots = ref.watch(selectedDaySlotsProvider);
    final async = ref.watch(appointmentsControllerProvider);
    final controller = ref.read(appointmentsControllerProvider.notifier);

    if (selected == null) return const Center(child: Text('Select a day'));
    if (async.hasError && !async.hasValue) return _buildError(async.error!, controller);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildHeader(context, selected),
        if (async.isLoading) const LinearProgressIndicator(minHeight: 2),
        Expanded(
          child: RefreshIndicator(
            onRefresh: controller.refresh,
            child: slots.isEmpty ? _buildEmpty() : _buildSlotList(context, ref, slots),
          ),
        ),
      ],
    );
  }

  Widget _buildError(Object error, AppointmentsController controller) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Error: $error'),
          TextButton(onPressed: controller.refresh, child: const Text('Retry')),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, DateTime selected) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Text(DateFormat('EEEE, d MMMM y').format(selected), style: Theme.of(context).textTheme.titleMedium),
    );
  }

  Widget _buildEmpty() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: const [SizedBox(height: 120, child: Center(child: Text('No appointments')))],
    );
  }

  Widget _buildSlotList(BuildContext context, WidgetRef ref, List<TimeSlot> slots) {
    final lookups = ref.watch(appointmentLookupsProvider).value;
    final controller = ref.read(appointmentsControllerProvider.notifier);

    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 88),
      itemCount: slots.length,
      itemBuilder: (context, index) {
        final slot = slots[index];

        if (slot.kind == SlotKind.free) return _buildFreeSlot(context, ref, slot);

        final a = slot.appointment!;
        return AppointmentTile(
          key: ValueKey(a.id),
          appointment: a,
          view: lookups?.view(a),
          onEdit: () => AppointmentFormPage.open(context, appointmentId: a.id),
          onToggleCancel: () => _run(
            context,
            () => controller.setStatus(a, a.isCancelled ? AppointmentStatus.scheduled : AppointmentStatus.cancelled),
            AppointmentValidator.statusFailed,
          ),
          onDelete: () => _run(context, () => controller.remove(a.id), AppointmentValidator.deleteFailed),
        );
      },
    );
  }

  Widget _buildFreeSlot(BuildContext context, WidgetRef ref, TimeSlot slot) {
    final hm = DateFormat.Hm();

    return ListTile(
      leading: const Icon(Icons.event_available, color: Colors.green),
      title: Text('Free  ${hm.format(slot.start)} – ${hm.format(slot.end)}'),
      subtitle: Text('${slot.end.difference(slot.start).inMinutes} min'),
      onTap: () {
        final filter = ref.read(appointmentFilterControllerProvider);
        AppointmentFormPage.open(
          context,
          start: slot.start,
          employeeId: filter.employeeId,
          clientId: filter.clientId,
          roomId: filter.roomId,
        );
      },
    );
  }

  Future<void> _run(BuildContext context, Future<void> Function() action, String fallback) async {
    try {
      await action();
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(AppointmentValidator.describe(e, fallback: fallback))));
    }
  }
}
