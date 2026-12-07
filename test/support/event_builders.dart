import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment_status.dart';

/// Усі тести подій відбуваються в одному дні, щоб числа в перевірках читались як час.
final DateTime testDay = DateTime(2030, 1, 15);

/// t(10, 30) = 10:30 цього дня.
DateTime t(int hour, [int minute = 0]) => DateTime(testDay.year, testDay.month, testDay.day, hour, minute);

Appointment appointment({
  int id = 1,
  int employeeId = 1,
  int serviceId = 1,
  int clientId = 1,
  int roomId = 1,
  DateTime? start,
  Duration duration = const Duration(hours: 1),
  AppointmentStatus status = AppointmentStatus.scheduled,
  String? notes,
  DateTime? deletedAt,
}) => Appointment(
  id: id,
  employeeId: employeeId,
  serviceId: serviceId,
  clientId: clientId,
  roomId: roomId,
  start: start ?? t(10),
  duration: duration,
  status: status,
  notes: notes,
  deletedAt: deletedAt,
);
