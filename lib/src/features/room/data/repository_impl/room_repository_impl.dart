import 'package:work_schedule/src/core/domain/validation/validation_exception.dart';
import 'package:work_schedule/src/features/room/data/data_source/room_data_source.dart';
import 'package:work_schedule/src/features/room/data/dtos/room_dto.dart';
import 'package:work_schedule/src/features/room/domain/entities/room.dart';
import 'package:work_schedule/src/features/room/domain/repositories/room_repository.dart';
import 'package:work_schedule/src/features/room/domain/validation/room_validator.dart';

class RoomRepositoryImpl implements RoomRepository {
  final RoomDataSource _ds;

  RoomRepositoryImpl(this._ds);

  @override
  Future<List<Room>> getAll({bool withOccupied = false, bool withDeleted = false}) async =>
      RoomDto.toEntityList(await _ds.fetchAll(withOccupied: withOccupied, withDeleted: withDeleted));

  @override
  Future<Room> getById(int id) async => RoomDto.toEntity(await _ds.fetchById(id));

  @override
  Future<int> create(Room room) {
    if (!room.isNew) {
      throw ArgumentError.value(room.id, 'room.id', 'Room is already saved');
    }

    _guard(room);

    return _ds.insert(RoomDto.fromEntity(room));
  }

  @override
  Future<Room> update(Room room) async {
    if (room.isNew) {
      throw ArgumentError.value(room.id, 'room.id', 'Cannot update unsaved Room');
    }

    _guard(room);
    await _ds.update(RoomDto.fromEntity(room));

    return room;
  }

  @override
  Future<void> softDelete(int id) async => await _ds.softDelete(id);

  @override
  Future<void> restore(int id) async => await _ds.restore(id);

  @override
  Future<void> delete(int id) async => await _ds.delete(id);

  void _guard(Room room) {
    final errors = RoomValidator.validate(room);

    if (errors.isNotEmpty) {
      throw ValidationException(errors);
    }
  }
}
