import 'package:work_schedule/src/features/event/data/dtos/appointment_dto.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';

abstract interface class AppointmentMapper {
  Appointment toEntity(AppointmentDto dto);
  AppointmentDto toDto(Appointment entity);
}
