import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:work_schedule/src/bridge/riverpod/core_providers.dart';
import 'package:work_schedule/src/features/client/client.dart';
import 'package:work_schedule/src/features/event/read_models/appointment_lookups.dart';
import 'package:work_schedule/src/features/room/room.dart';

part 'appointment_lookup_providers.g.dart';

@riverpod
Future<AppointmentLookups> appointmentLookups(Ref ref) async {
  final (clients, rooms, employees, services) = await (
    ref.watch(clientRepositoryProvider).getAll(filter: const ClientFilter(onlyActive: false, withDeleted: true)),
    ref.watch(roomRepositoryProvider).getAll(withOccupied: true, withDeleted: true),
    ref.watch(employeeRepositoryProvider).getAllEmployees(withDeleted: true),
    ref.watch(serviceRepositoryProvider).getAllServices(includeDeleted: false),
  ).wait;

  return AppointmentLookups(
    clients: {for (final c in clients) c.id: c},
    rooms: {for (final r in rooms) r.id: r},
    employees: {for (final e in employees) ?e.id: e},
    services: {for (final s in services) ?s.id: s},
  );
}
