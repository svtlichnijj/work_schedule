import 'package:work_schedule/src/features/event/data/dtos/appointment_dto.dart';
import 'package:work_schedule/src/features/event/data/mappers/appointment_mapper.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment_status.dart';

class AppointmentDirectMapper implements AppointmentMapper {
  const AppointmentDirectMapper();

  @override
  Appointment toEntity(AppointmentDto d) => Appointment(
    id: d.id,
    employeeId: d.employeeId,
    serviceId: d.serviceId,
    clientId: d.clientId,
    roomId: d.roomId,
    start: DateTime.fromMillisecondsSinceEpoch(d.startMs),
    duration: Duration(milliseconds: d.endMs - d.startMs),
    status: AppointmentStatus.values.asNameMap()[d.status] ?? AppointmentStatus.scheduled,
    notes: d.notes,
    deletedAt: d.deletedAt == null ? null : DateTime.fromMillisecondsSinceEpoch(d.deletedAt!),
  );

  @override
  AppointmentDto toDto(Appointment a) => AppointmentDto(
    id: a.id,
    employeeId: a.employeeId,
    serviceId: a.serviceId,
    clientId: a.clientId,
    roomId: a.roomId,
    startMs: a.start.millisecondsSinceEpoch,
    endMs: a.end.millisecondsSinceEpoch,
    status: a.status.name,
    notes: a.notes,
    deletedAt: a.deletedAt?.millisecondsSinceEpoch,
  );
}
