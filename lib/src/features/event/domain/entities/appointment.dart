import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:work_schedule/src/features/event/domain/entities/appointment_status.dart';

part 'appointment.freezed.dart';

@freezed
sealed class Appointment with _$Appointment {
  static const int newId = -1;

  const factory Appointment({
    @Default(Appointment.newId) int id,
    required int employeeId,
    required int serviceId,
    required int clientId,
    required int roomId,
    required DateTime start,
    required DateTime end,
    @Default(AppointmentStatus.scheduled) AppointmentStatus status,
    String? notes,
    DateTime? deletedAt,
  }) = _Appointment;

  const Appointment._();

  bool get isNew => id <= 0;
  bool get isDeleted => deletedAt != null;
  bool get isCancelled => status == AppointmentStatus.cancelled;

  bool get blocksSlot => !isDeleted && !isCancelled;

  Duration get duration => end.difference(start);

  bool overlaps(Appointment other) => start.isBefore(other.end) && other.start.isBefore(end);
}
