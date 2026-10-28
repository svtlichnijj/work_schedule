import 'package:work_schedule/src/features/room/data/data_source/room_cfs_collection.dart';
import 'package:work_schedule/src/features/room/data/data_source/room_data_source.dart';
import 'package:work_schedule/src/features/room/data/dtos/room_dto.dart';
import 'package:work_schedule/src/features/room/data/schemas/room_field_firebase.dart';

class RoomFirestoreDataSource implements RoomDataSource {
  final RoomCfsCollection _collection;

  const RoomFirestoreDataSource(this._collection);

  @override
  Future<List<RoomDto>> fetchAll({bool withOccupied = false, bool withDeleted = false}) async =>
      (await _collection.fetchAll(withOccupied: withOccupied, withDeleted: withDeleted)).map(RoomDto.fromMap).toList();

  // @override
  Stream<List<RoomDto>> watchAll({bool withOccupied = false, bool withDeleted = false}) =>
      _collection.watchAll(withDeleted: withDeleted).map((maps) => maps.map(RoomDto.fromMap).toList());

  @override
  Future<RoomDto> fetchById(int id) async => RoomDto.fromMap(await _collection.fetchById(id));

  @override
  Future<int> insert(RoomDto dto) => _collection.insert(dto.toMap()..remove(RoomFieldFirestore.id.key));

  @override
  Future<void> update(RoomDto dto) => _collection.update(
    dto.id,
    dto.toMap()
      ..remove(RoomFieldFirestore.id.key)
      ..remove(RoomFieldFirestore.deletedAt.key),
  );

  @override
  Future<void> softDelete(int id) => _collection.softDelete(id);

  @override
  Future<void> restore(int id) => _collection.restore(id);

  @override
  Future<void> delete(int id) => _collection.delete(id);
}
