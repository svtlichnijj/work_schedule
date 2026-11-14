import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:table_calendar/table_calendar.dart';

part 'calendar_state.freezed.dart';

@freezed
sealed class CalendarState with _$CalendarState {
  const factory CalendarState({
    required DateTime focusedDay,
    DateTime? selectedDay,
    @Default(CalendarFormat.month) CalendarFormat format,
  }) = _CalendarState;
}
