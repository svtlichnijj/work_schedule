import 'package:work_schedule/src/features/event/data/data_source/appointment_cfs_collection.dart';
import 'package:work_schedule/src/features/event/data/data_source/appointment_data_source.dart';
import 'package:work_schedule/src/features/event/data/dtos/appointment_dto.dart';
import 'package:work_schedule/src/features/event/data/schemas/appointment_field_firebase.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment_status.dart';
import 'package:work_schedule/src/features/event/domain/validation/appointment_validator.dart';

class AppointmentFirestoreDataSource implements AppointmentDataSource {
  final AppointmentCfsCollection _collection;

  const AppointmentFirestoreDataSource(this._collection);

  @override
  Future<List<AppointmentDto>> fetchInRange({
    required int fromMs,
    required int toMs,
    int? employeeId,
    int? clientId,
    int? roomId,
    bool includeCancelled = false,
    bool withDeleted = false,
  }) async {
    final earliestStartMs = fromMs - AppointmentValidator.maxDuration.inMilliseconds;
    final maps = await _collection.fetchStartingBetween(earliestStartMs, toMs);

    return maps
        .map(AppointmentDto.fromMap)
        .where(
          (d) =>
              d.endMs > fromMs &&
              (employeeId == null || d.employeeId == employeeId) &&
              (clientId == null || d.clientId == clientId) &&
              (roomId == null || d.roomId == roomId) &&
              (includeCancelled || d.status != AppointmentStatus.cancelled.name) &&
              (withDeleted || d.deletedAt == null),
        )
        .toList();
  }

  @override
  Future<AppointmentDto> fetchById(int id) async {
    final map = await _collection.fetchById(id);
    return AppointmentDto.fromMap(map);
  }

  @override
  Future<int> insert(AppointmentDto dto) => _collection.insert(dto.toMap()..remove(AppointmentFieldFirestore.id.key));

  @override
  Future<void> update(AppointmentDto dto) => _collection.update(
    dto.id,
    dto.toMap()
      ..remove(AppointmentFieldFirestore.id.key)
      ..remove(AppointmentFieldFirestore.deletedAt.key),
  );

  @override
  Future<void> softDelete(int id) => _collection.softDelete(id);

  @override
  Future<void> restore(int id) => _collection.restore(id);

  @override
  Future<void> delete(int id) => _collection.delete(id);
}
