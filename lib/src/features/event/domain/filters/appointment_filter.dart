import 'package:freezed_annotation/freezed_annotation.dart';

part 'appointment_filter.freezed.dart';

@freezed
sealed class AppointmentFilter with _$AppointmentFilter {
  const factory AppointmentFilter({
    int? employeeId,
    int? clientId,
    int? roomId,
    @Default(false) bool includeCancelled,
    @Default(false) bool withDeleted,
  }) = _AppointmentFilter;
}
