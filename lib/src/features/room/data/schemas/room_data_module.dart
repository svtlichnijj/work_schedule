import 'package:work_schedule/src/core/data/bootstrap/data_module.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/firestore_id_generator.dart';
import 'package:work_schedule/src/features/room/data/schemas/room_schema.dart';
import 'package:work_schedule/src/features/room/data/schemas/room_field_firebase.dart';
import 'package:work_schedule/src/features/room/data/schemas/room_field_sqflite.dart';

class RoomDataModule extends DataModule {
  const RoomDataModule();

  @override
  String get uName => 'room';

  static const List<({int id, String name, int? capacity, int isAvailable, int? deletedAt})> _seed = [
    (id: 1, name: 'Breeze', capacity: 1, isAvailable: 1, deletedAt: null),
    (id: 2, name: 'Oasis', capacity: 2, isAvailable: 1, deletedAt: null),
    (id: 3, name: 'Sheen', capacity: 1, isAvailable: 1, deletedAt: null),
  ];

  @override
  List<SqfliteMigration> get sqfliteMigrations => [
    (db) => db.execute('''
          CREATE TABLE ${RoomSchema.tableName} (
            ${RoomFieldSqflite.id.key} INTEGER PRIMARY KEY AUTOINCREMENT,
            ${RoomFieldSqflite.name.key} TEXT NOT NULL,
            ${RoomFieldSqflite.capacity.key} INTEGER NOT NULL DEFAULT 1,
            ${RoomFieldSqflite.isAvailable.key} INTEGER NOT NULL DEFAULT 1,
            ${RoomFieldSqflite.deletedAt.key} INTEGER
          )
        '''),
    (db) async {
      final batch = db.batch();

      for (final r in _seed) {
        batch.insert(RoomSchema.tableName, {
          RoomFieldSqflite.id.key: r.id,
          RoomFieldSqflite.name.key: r.name,
          RoomFieldSqflite.capacity.key: r.capacity,
          RoomFieldSqflite.isAvailable.key: r.isAvailable,
          RoomFieldSqflite.deletedAt.key: r.deletedAt,
        });
      }

      await batch.commit(noResult: true);
    },
  ];

  @override
  List<FirestoreMigration> get firestoreMigrations => [
    (fs) async {
      final batch = fs.batch();
      final rooms = fs.collection(RoomSchema.collectionName);

      for (final r in _seed) {
        batch.set(rooms.doc('${r.id}'), {
          RoomFieldFirestore.id.key: r.id,
          RoomFieldFirestore.name.key: r.name,
          RoomFieldFirestore.capacity.key: r.capacity,
          RoomFieldFirestore.isAvailable.key: r.isAvailable,
          RoomFieldFirestore.deletedAt.key: r.deletedAt,
        });
      }

      FirestoreIdGenerator(fs).setLast(batch, RoomSchema.collectionName, _seed.length);
      await batch.commit();
    },
  ];
}
