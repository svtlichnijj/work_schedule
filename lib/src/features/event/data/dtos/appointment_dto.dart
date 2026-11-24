import 'package:work_schedule/src/features/event/data/schemas/appointment_field_sqflite.dart';

class AppointmentDto {
  final int id;
  final int employeeId;
  final int serviceId;
  final int clientId;
  final int roomId;
  final int startMs;
  final int endMs;
  final String status;
  final String? notes;
  final int? deletedAt;

  const AppointmentDto({
    required this.id,
    required this.employeeId,
    required this.serviceId,
    required this.clientId,
    required this.roomId,
    required this.startMs,
    required this.endMs,
    this.status = 'scheduled',
    this.notes,
    this.deletedAt,
  });

  bool get isNew => id <= 0;

  factory AppointmentDto.fromMap(Map<String, Object?> m) => AppointmentDto(
    id: (m[AppointmentFieldSqflite.id.key] as num).toInt(),
    employeeId: (m[AppointmentFieldSqflite.employeeId.key] as num).toInt(),
    serviceId: (m[AppointmentFieldSqflite.serviceId.key] as num).toInt(),
    clientId: (m[AppointmentFieldSqflite.clientId.key] as num).toInt(),
    roomId: (m[AppointmentFieldSqflite.roomId.key] as num).toInt(),
    startMs: (m[AppointmentFieldSqflite.startMs.key] as num).toInt(),
    endMs: (m[AppointmentFieldSqflite.endMs.key] as num).toInt(),
    status: m[AppointmentFieldSqflite.status.key] as String,
    notes: m[AppointmentFieldSqflite.notes.key] as String?,
    deletedAt: (m[AppointmentFieldSqflite.deletedAt.key] as num?)?.toInt(),
  );

  Map<String, Object?> toMap() => {
    if (!isNew) AppointmentFieldSqflite.id.key: id,
    AppointmentFieldSqflite.employeeId.key: employeeId,
    AppointmentFieldSqflite.serviceId.key: serviceId,
    AppointmentFieldSqflite.clientId.key: clientId,
    AppointmentFieldSqflite.roomId.key: roomId,
    AppointmentFieldSqflite.startMs.key: startMs,
    AppointmentFieldSqflite.endMs.key: endMs,
    AppointmentFieldSqflite.status.key: status,
    AppointmentFieldSqflite.notes.key: notes,
    AppointmentFieldSqflite.deletedAt.key: deletedAt,
  };
}
