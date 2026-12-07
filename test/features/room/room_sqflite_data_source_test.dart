import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/features/room/data/data_source/room_sqflite_data_source.dart';
import 'package:work_schedule/src/features/room/data/dtos/room_dto.dart';
import 'package:work_schedule/src/features/room/data/schemas/room_data_module.dart';
import 'package:work_schedule/src/features/room/data/schemas/room_schema.dart';
import 'package:work_schedule/src/features/room/domain/entities/room.dart';

import '../../support/test_database.dart';

void main() {
  initSqfliteForTests();

  late InMemorySqfliteProvider sqflite;
  late RoomSqfliteDataSource source;

  setUp(() async {
    sqflite = await openTestDatabase([RoomDataModule()]);
    await sqflite.db.delete(RoomSchema.tableName); // прибираємо демо-дані
    source = RoomSqfliteDataSource(sqflite);
  });
  tearDown(() => sqflite.close());

  Future<List<String>> names({bool withOccupied = false, bool withDeleted = false}) async =>
      (await source.fetchAll(withOccupied: withOccupied, withDeleted: withDeleted)).map((r) => r.name).toList();

  test('fetchAll respects withOccupied and withDeleted (regression: parameters were ignored)', () async {
    await source.insert(RoomDto(id: Room.newId, name: 'Available'));
    await source.insert(RoomDto(id: Room.newId, name: 'Unavailable', isAvailable: false));
    final deleted = await source.insert(RoomDto(id: Room.newId, name: 'Deleted'));
    await source.softDelete(deleted);

    expect(await names(), ['Available']);
    expect(await names(withOccupied: true), ['Available', 'Unavailable']);
    expect(await names(withDeleted: true), ['Available', 'Deleted']);
    expect(await names(withOccupied: true, withDeleted: true), ['Available', 'Deleted', 'Unavailable']);
  });

  test('isAvailable is stored as 0/1 and read back', () async {
    final id = await source.insert(RoomDto(id: Room.newId, name: 'X', isAvailable: false));

    expect((await source.fetchById(id)).isAvailable, isFalse);
  });
}
