import 'package:work_schedule/src/core/domain/validation/validation_exception.dart';
import 'package:work_schedule/src/features/event/data/data_source/appointment_data_source.dart';
import 'package:work_schedule/src/features/event/data/mappers/appointment_mapper.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';
import 'package:work_schedule/src/features/event/domain/entities/date_range.dart';
import 'package:work_schedule/src/features/event/domain/filters/appointment_filter.dart';
import 'package:work_schedule/src/features/event/domain/repositories/appointment_repository.dart';
import 'package:work_schedule/src/features/event/domain/validation/appointment_validator.dart';

class AppointmentRepositoryImpl implements AppointmentRepository {
  final AppointmentDataSource _source;
  final AppointmentMapper _mapper;

  const AppointmentRepositoryImpl(this._source, this._mapper);

  @override
  Future<List<Appointment>> find({
    required DateRange range,
    AppointmentFilter filter = const AppointmentFilter(),
  }) async {
    final dtos = await _source.fetchInRange(
      fromMs: range.from.millisecondsSinceEpoch,
      toMs: range.to.millisecondsSinceEpoch,
      employeeId: filter.employeeId,
      clientId: filter.clientId,
      roomId: filter.roomId,
      includeCancelled: filter.includeCancelled,
      withDeleted: filter.withDeleted,
    );
    return dtos.map(_mapper.toEntity).toList();
  }

  @override
  Future<Appointment> getById(int id) async => _mapper.toEntity(await _source.fetchById(id));

  @override
  Future<int> create(Appointment appointment) {
    if (!appointment.isNew) {
      throw ArgumentError.value(appointment.id, 'appointment.id', 'Appointment is already saved');
    }

    _guard(appointment);

    return _source.insert(_mapper.toDto(appointment));
  }

  @override
  Future<Appointment> update(Appointment appointment) async {
    if (appointment.isNew) {
      throw ArgumentError.value(appointment.id, 'appointment.id', 'Cannot update unsaved Appointment');
    }

    _guard(appointment);
    await _source.update(_mapper.toDto(appointment));

    return appointment;
  }

  @override
  Future<void> softDelete(int id) => _source.softDelete(id);

  @override
  Future<void> restore(int id) => _source.restore(id);

  @override
  Future<void> delete(int id) => _source.delete(id);

  void _guard(Appointment appointment) {
    final errors = AppointmentValidator.validate(appointment);

    if (errors.isNotEmpty) {
      throw ValidationException(errors);
    }
  }
}
