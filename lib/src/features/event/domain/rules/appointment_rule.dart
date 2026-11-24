import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';

abstract interface class AppointmentRule {
  String? check(Appointment candidate, List<Appointment> others);
}
