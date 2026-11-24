import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';
import 'package:work_schedule/src/features/event/domain/extensions/date_time_x.dart';
import 'package:work_schedule/src/features/event/domain/services/schedule_calculator.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/appointment_filter_controller.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/appointments_controller.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/calendar_controller.dart';

part 'calendar_providers.g.dart';

@riverpod
Map<DateTime, List<Appointment>> appointmentsByDay(Ref ref) {
  final list = ref.watch(appointmentsControllerProvider).value ?? const <Appointment>[];
  final map = <DateTime, List<Appointment>>{};
  for (final a in list) {
    map.putIfAbsent(a.start.dateOnlyUtc, () => []).add(a);
  }
  return map;
}

@riverpod
Map<DateTime, DayLoad> dayLoads(Ref ref) {
  const calculator = ScheduleCalculator();
  final byDay = ref.watch(appointmentsByDayProvider);
  return {for (final e in byDay.entries) e.key: calculator.load(e.key, e.value)};
}

@riverpod
List<TimeSlot> selectedDaySlots(Ref ref) {
  final selected = ref.watch(calendarControllerProvider.select((s) => s.selectedDay));
  if (selected == null) return const [];

  final byDay = ref.watch(appointmentsByDayProvider);
  final hasResource = ref.watch(
    appointmentFilterControllerProvider.select((f) => f.employeeId != null || f.roomId != null),
  );

  return const ScheduleCalculator().slots(
    selected,
    byDay[selected.dateOnlyUtc] ?? const <Appointment>[],
    withFreeGaps: hasResource,
  );
}
