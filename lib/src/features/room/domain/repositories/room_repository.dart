import 'package:work_schedule/src/features/room/domain/entities/room.dart';

abstract interface class RoomRepository {
  Future<List<Room>> getAll({bool withOccupied = false, bool withDeleted = false});
  // Stream<List<Room>> watchAll({bool withOccupied = false, bool withDeleted = false});
  Future<Room> getById(int id);
  Future<int> create(Room room);
  Future<Room> update(Room room);
  Future<void> softDelete(int id);
  Future<void> restore(int id);
  Future<void> delete(int id);
}
