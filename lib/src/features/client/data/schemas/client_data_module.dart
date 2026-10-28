import 'dart:math' as math;

import 'package:work_schedule/src/core/data/bootstrap/data_module.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/firestore_id_generator.dart';
import 'package:work_schedule/src/features/client/data/schemas/client_contact_field_firebase.dart';
import 'package:work_schedule/src/features/client/data/schemas/client_contact_field_sqflite.dart';
import 'package:work_schedule/src/features/client/data/schemas/client_contact_schema.dart';
import 'package:work_schedule/src/features/client/data/schemas/client_field_firebase.dart';
import 'package:work_schedule/src/features/client/data/schemas/client_field_sqflite.dart';
import 'package:work_schedule/src/features/client/data/schemas/client_schema.dart';

class ClientDataModule extends DataModule {
  const ClientDataModule();

  @override
  String get uName => 'client';

  static const List<
    ({
      int id,
      String name,
      String? surname,
      int isActive,
      String? phoneNumber,
      String? notes,
      List<(String, String)> contacts,
      int? deletedAt,
    })
  >
  _seed = [
    (
      id: 1,
      name: 'Olena',
      surname: 'Pchilka',
      isActive: 1,
      phoneNumber: '000000001',
      notes: null,
      contacts: [('email', 'op@gmail.com'), ('telegram', '@olena')],
      deletedAt: null,
    ),
    (
      id: 2,
      name: 'Ivan',
      surname: '',
      isActive: 1,
      phoneNumber: '000000002',
      notes: 'Prefers morning slots',
      contacts: [('email', 'ivan@ukr.net')],
      deletedAt: null,
    ),
    (id: 3, name: 'Maria', surname: null, isActive: 1, phoneNumber: null, notes: null, contacts: [], deletedAt: null),
  ];

  @override
  List<SqfliteMigration> get sqfliteMigrations => [
    (db) => db.execute('''
      CREATE TABLE ${ClientSchema.tableName} (
        ${ClientFieldSqflite.id.key} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${ClientFieldSqflite.name.key} TEXT NOT NULL,
        ${ClientFieldSqflite.surname.key} TEXT,
        ${ClientFieldSqflite.isActive.key} INTEGER NOT NULL DEFAULT 1 CHECK (${ClientFieldSqflite.isActive.key} IN (0, 1)),
        ${ClientFieldSqflite.phoneNumber.key} TEXT,
        ${ClientFieldSqflite.notes.key} TEXT,
        ${ClientFieldSqflite.deletedAt.key} INTEGER
      )
    '''),

    (db) async {
      await db.execute('''
        CREATE TABLE ${ClientContactSchema.tableName} (
          ${ClientContactFieldSqflite.id.key} INTEGER PRIMARY KEY AUTOINCREMENT,
          ${ClientContactFieldSqflite.clientId.key} INTEGER NOT NULL,
          ${ClientContactFieldSqflite.type.key} TEXT NOT NULL,
          ${ClientContactFieldSqflite.value.key} TEXT NOT NULL,
          FOREIGN KEY (${ClientContactFieldSqflite.clientId.key})
            REFERENCES ${ClientSchema.tableName} (${ClientFieldSqflite.id.key}) ON DELETE CASCADE
        )
      ''');
      await db.execute(
        'CREATE INDEX idx_client_contacts_client_id '
        'ON ${ClientContactSchema.tableName} (${ClientContactFieldSqflite.clientId.key})',
      );
    },

    (db) async {
      final batch = db.batch();

      for (final c in _seed) {
        batch.insert(ClientSchema.tableName, {
          ClientFieldSqflite.id.key: c.id,
          ClientFieldSqflite.name.key: c.name,
          ClientFieldSqflite.surname.key: c.surname,
          ClientFieldSqflite.isActive.key: c.isActive,
          ClientFieldSqflite.phoneNumber.key: c.phoneNumber,
          ClientFieldSqflite.notes.key: c.notes,
          ClientFieldSqflite.deletedAt.key: c.deletedAt,
        });
        for (final (type, value) in c.contacts) {
          batch.insert(ClientContactSchema.tableName, {
            ClientContactFieldSqflite.clientId.key: c.id,
            ClientContactFieldSqflite.type.key: type,
            ClientContactFieldSqflite.value.key: value,
          });
        }
      }

      await batch.commit(noResult: true);
    },
  ];

  @override
  List<FirestoreMigration> get firestoreMigrations => [
    (fs) async {
      final batch = fs.batch();
      final clients = fs.collection(ClientSchema.collectionName);

      for (final c in _seed) {
        batch.set(clients.doc('${c.id}'), {
          ClientFieldFirestore.id.key: c.id,
          ClientFieldFirestore.name.key: c.name,
          ClientFieldFirestore.surname.key: c.surname,
          ClientFieldFirestore.isActive.key: c.isActive,
          ClientFieldFirestore.phoneNumber: c.phoneNumber,
          ClientFieldFirestore.notes.key: c.notes,
          ClientFieldFirestore.contacts.key: [
            for (final (type, value) in c.contacts)
              {ClientContactFieldFirestore.type.key: type, ClientContactFieldFirestore.value.key: value},
          ],
          ClientFieldFirestore.deletedAt.key: null,
        });
      }

      final maxId = _seed.fold<int>(0, (m, c) => math.max(m, c.id));
      FirestoreIdGenerator(fs).setLast(batch, ClientSchema.collectionName, maxId);

      await batch.commit();
    },
  ];
}
