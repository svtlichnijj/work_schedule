import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';
import 'package:work_schedule/src/features/event/domain/rules/appointment_rule.dart';
import 'package:work_schedule/src/features/event/domain/validation/appointment_validator.dart';

class EmployeeFreeRule implements AppointmentRule {
  const EmployeeFreeRule();

  @override
  String? check(Appointment c, List<Appointment> others) =>
      others.any((e) => e.employeeId == c.employeeId && e.overlaps(c)) ? AppointmentValidator.employeeBusy : null;
}

class RoomFreeRule implements AppointmentRule {
  const RoomFreeRule();

  @override
  String? check(Appointment c, List<Appointment> others) =>
      others.any((e) => e.roomId == c.roomId && e.overlaps(c)) ? AppointmentValidator.roomBusy : null;
}

class ClientFreeRule implements AppointmentRule {
  const ClientFreeRule();

  @override
  String? check(Appointment c, List<Appointment> others) =>
      others.any((e) => e.clientId == c.clientId && e.overlaps(c)) ? AppointmentValidator.clientBusy : null;
}
