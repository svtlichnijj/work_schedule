import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:table_calendar/table_calendar.dart';

import 'package:work_schedule/src/features/event/domain/entities/date_range.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/calendar_state.dart';

part 'calendar_controller.g.dart';

@riverpod
class CalendarController extends _$CalendarController {
  @override
  CalendarState build() {
    final now = DateTime.now();
    return CalendarState(focusedDay: now, selectedDay: now);
  }

  void selectDay(DateTime selected, DateTime focused) =>
      state = state.copyWith(selectedDay: selected, focusedDay: focused);

  void changePage(DateTime focused) => state = state.copyWith(focusedDay: focused);

  void changeFormat(CalendarFormat format) => state = state.copyWith(format: format);

  void goToToday() {
    final now = DateTime.now();
    state = state.copyWith(selectedDay: now, focusedDay: now);
  }
}

@riverpod
DateRange visibleRange(Ref ref) {
  final focused = ref.watch(calendarControllerProvider.select((s) => s.focusedDay));

  return (
    from: DateTime(focused.year, focused.month, 1).subtract(const Duration(days: 14)),
    to: DateTime(focused.year, focused.month + 1, 1).add(const Duration(days: 14)),
  );
}
