import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';
import 'package:work_schedule/src/features/event/domain/entities/date_range.dart';
import 'package:work_schedule/src/features/event/domain/filters/appointment_filter.dart';

abstract interface class AppointmentRepository {
  Future<List<Appointment>> find({required DateRange range, AppointmentFilter filter = const AppointmentFilter()});
  Future<Appointment> getById(int id);
  Future<int> create(Appointment appointment);
  Future<Appointment> update(Appointment appointment);
  Future<void> softDelete(int id);
  Future<void> restore(int id);
  Future<void> delete(int id);
}
