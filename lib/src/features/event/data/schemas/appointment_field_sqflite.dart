import 'package:work_schedule/src/features/event/data/schemas/appointment_field.dart';

enum AppointmentFieldSqflite {
  id(AppointmentField.id, 'id'),
  employeeId(AppointmentField.employeeId, 'employee_id'),
  serviceId(AppointmentField.serviceId, 'service_id'),
  clientId(AppointmentField.clientId, 'client_id'),
  roomId(AppointmentField.roomId, 'room_id'),
  startMs(AppointmentField.startMs, 'start_ms'),
  endMs(AppointmentField.endMs, 'end_ms'),
  status(AppointmentField.status, 'status'),
  notes(AppointmentField.notes, 'notes'),
  deletedAt(AppointmentField.deletedAt, 'deleted_at');

  final AppointmentField base;
  final String key;
  static const String alias = 'appointment';

  const AppointmentFieldSqflite(this.base, this.key);

  String get withAlias => '$alias.$key';
}
