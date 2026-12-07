import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';
import 'package:work_schedule/src/features/event/domain/entities/date_range.dart';
import 'package:work_schedule/src/features/event/domain/filters/appointment_filter.dart';
import 'package:work_schedule/src/features/event/domain/repositories/appointment_repository.dart';

class FakeAppointmentRepository implements AppointmentRepository {
  final List<Appointment> items;
  final List<Appointment> created = [];
  final List<Appointment> updated = [];
  int findCalls = 0;

  FakeAppointmentRepository([Iterable<Appointment> items = const []]) : items = [...items];

  /// Перетин із діапазоном, як у справжніх джерелах; фільтр тут не застосовується.
  @override
  Future<List<Appointment>> find({
    required DateRange range,
    AppointmentFilter filter = const AppointmentFilter(),
  }) async {
    findCalls++;
    return items.where((a) => a.start.isBefore(range.to) && a.end.isAfter(range.from)).toList();
  }

  @override
  Future<int> create(Appointment appointment) async {
    created.add(appointment);
    return 100;
  }

  @override
  Future<Appointment> update(Appointment appointment) async {
    updated.add(appointment);
    return appointment;
  }

  @override
  Future<Appointment> getById(int id) => throw UnimplementedError();

  @override
  Future<void> softDelete(int id) => throw UnimplementedError();

  @override
  Future<void> restore(int id) => throw UnimplementedError();

  @override
  Future<void> delete(int id) => throw UnimplementedError();
}
