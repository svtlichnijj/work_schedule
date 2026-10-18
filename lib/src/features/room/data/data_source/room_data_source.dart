import 'package:work_schedule/src/features/room/data/dtos/room_dto.dart';

abstract class RoomDataSource {
  Future<List<RoomDto>> fetchAll({bool withOccupied = false, bool withDeleted = false});
  // Stream<List<RoomDto>> watchAll({bool withOccupied = false, bool withDeleted = false});
  Future<RoomDto> fetchById(int id);
  Future<int> insert(RoomDto dto);
  Future<void> update(RoomDto dto);
  Future<void> softDelete(int id);
  Future<void> restore(int id);
  Future<void> delete(int id);
}
