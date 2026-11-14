import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';

class OverlapChecker {
  const OverlapChecker();

  List<Appointment> byEmployee(Appointment c, Iterable<Appointment> existing) =>
      _conflicts(c, existing, (e) => e.employeeId == c.employeeId);

  List<Appointment> byRoom(Appointment c, Iterable<Appointment> existing) =>
      _conflicts(c, existing, (e) => e.roomId == c.roomId);

  List<Appointment> byClient(Appointment c, Iterable<Appointment> existing) =>
      _conflicts(c, existing, (e) => e.clientId == c.clientId);

  List<Appointment> _conflicts(
    Appointment c,
    Iterable<Appointment> existing,
    bool Function(Appointment) sameResource,
  ) => existing.where((e) => e.id != c.id && e.blocksSlot && sameResource(e) && e.overlaps(c)).toList();
}
