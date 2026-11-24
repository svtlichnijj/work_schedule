import 'package:work_schedule/src/core/domain/entities/employee.dart';
import 'package:work_schedule/src/core/domain/entities/service.dart';
import 'package:work_schedule/src/features/client/client.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';
import 'package:work_schedule/src/features/event/read_models/appointment_view.dart';
import 'package:work_schedule/src/features/room/room.dart';

class AppointmentLookups {
  final Map<int, Client> clients;
  final Map<int, Room> rooms;
  final Map<int, Employee> employees;
  final Map<int, Service> services;

  const AppointmentLookups({
    required this.clients,
    required this.rooms,
    required this.employees,
    required this.services,
  });

  AppointmentView view(Appointment a) => AppointmentView(
    appointment: a,
    client: clients[a.clientId],
    room: rooms[a.roomId],
    employee: employees[a.employeeId],
    service: services[a.serviceId],
  );

  Map<int, String> clientOptions({int? keep}) =>
      _options(clients, (c) => c.fullName, (c) => c.isActive && !c.isDeleted, keep);
  Map<int, String> roomOptions({int? keep}) =>
      _options(rooms, (r) => r.name, (r) => r.isAvailable && !r.isDeleted, keep);
  Map<int, String> employeeOptions({int? keep}) => _options(employees, (e) => e.name, (e) => e.deletedAt == null, keep);
  Map<int, String> serviceOptions({int? keep}) => _options(services, (s) => s.name, (s) => s.deletedAt == null, keep);

  static Map<int, String> _options<T>(
    Map<int, T> source,
    String Function(T) label,
    bool Function(T) available,
    int? keep,
  ) {
    final entries = [
      for (final e in source.entries)
        if (available(e.value) || e.key == keep) e,
    ]..sort((a, b) => label(a.value).toLowerCase().compareTo(label(b.value).toLowerCase()));

    return {for (final e in entries) e.key: label(e.value)};
  }
}
