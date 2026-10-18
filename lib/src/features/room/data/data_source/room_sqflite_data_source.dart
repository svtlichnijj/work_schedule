import 'package:sqflite/sqflite.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/abstract_sqflite_provider.dart';
import 'package:work_schedule/src/features/room/data/data_source/room_data_source.dart';
import 'package:work_schedule/src/features/room/data/dtos/room_dto.dart';
import 'package:work_schedule/src/features/room/data/schemas/room_field_sqflite.dart';
import 'package:work_schedule/src/features/room/data/schemas/room_schema.dart';

class RoomSqfliteDataSource implements RoomDataSource {
  final AbstractSqfliteProvider _sqlite;

  RoomSqfliteDataSource(this._sqlite);

  Future<Database> get _db async => await _sqlite.database;
  final String tableName = RoomSchema.tableName;

  @override
  Future<List<RoomDto>> fetchAll({bool withOccupied = false, bool withDeleted = false}) async {
    final (:queryWhere, :queryWhereArgs) = _buildWhereClause(withOccupied: withOccupied, withDeleted: withDeleted);

    final rows = await (await _db).query(
      tableName,
      where: queryWhere,
      whereArgs: queryWhereArgs.isEmpty ? null : queryWhereArgs,
      orderBy: RoomFieldSqflite.name.key,
    );
    return rows.map(RoomDto.fromMap).toList();
  }

  @override
  Future<RoomDto> fetchById(int id) async {
    final List<Map<String, dynamic>> maps = await (await _db).query(
      tableName,
      where: '${RoomFieldSqflite.id.key} = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (maps.isEmpty) {
      throw StateError('Room with id=$id not found');
    }

    return RoomDto.fromMap(maps.first);
  }

  @override
  Future<int> insert(RoomDto dto) async =>
      await (await _db).insert(tableName, dto.toMap()..remove(RoomFieldSqflite.id.key));

  @override
  Future<void> update(RoomDto dto) async => await (await _db).update(
    tableName,
    dto.toMap()
      ..remove(RoomFieldSqflite.id.key)
      ..remove(RoomFieldSqflite.deletedAt.key),
    where: '${RoomFieldSqflite.id.key} = ?',
    whereArgs: [dto.id],
  );

  @override
  Future<void> softDelete(int id) async => await (await _db).update(
    tableName,
    {RoomFieldSqflite.deletedAt.key: DateTime.now().millisecondsSinceEpoch},
    where: '${RoomFieldSqflite.id.key} = ?',
    whereArgs: [id],
  );

  @override
  Future<void> restore(int id) async => await (await _db).update(
    tableName,
    {RoomFieldSqflite.deletedAt.key: null},
    where: '${RoomFieldSqflite.id.key} = ?',
    whereArgs: [id],
  );

  @override
  Future<void> delete(int id) async =>
      await (await _db).delete(tableName, where: '${RoomFieldSqflite.id.key} = ?', whereArgs: [id]);

  ({String? queryWhere, List<dynamic> queryWhereArgs}) _buildWhereClause({
    bool withOccupied = false,
    bool withDeleted = false,
  }) {
    List<String> conditions = [];
    List<dynamic> whereArgs = [];

    if (!withOccupied) {
      conditions.add(' ${RoomFieldSqflite.isAvailable.key} = ? ');
      whereArgs.add(1);
    }

    if (!withDeleted) {
      conditions.add(' ${RoomFieldSqflite.deletedAt.key} IS NULL ');
    }

    String? whereString = conditions.isNotEmpty ? conditions.join(' AND ') : null;

    return (queryWhere: whereString, queryWhereArgs: whereArgs);
  }
}
