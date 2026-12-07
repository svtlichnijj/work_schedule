import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite/sqflite.dart';

import 'package:work_schedule/src/features/client/data/data_source/client_sqflite_data_source.dart';
import 'package:work_schedule/src/features/client/data/dtos/client_contact_dto.dart';
import 'package:work_schedule/src/features/client/data/dtos/client_dto.dart';
import 'package:work_schedule/src/features/client/data/schemas/client_contact_schema.dart';
import 'package:work_schedule/src/features/client/data/schemas/client_data_module.dart';
import 'package:work_schedule/src/features/client/data/schemas/client_schema.dart';

import '../../support/test_database.dart';

void main() {
  initSqfliteForTests();

  late InMemorySqfliteProvider sqflite;
  late ClientSqfliteDataSource source;

  ClientDto clientDto({
    int id = -1,
    String name = 'A',
    bool isActive = true,
    int? deletedAt,
    List<ClientContactDto>? contacts,
  }) => ClientDto(id: id, name: name, isActive: isActive, deletedAt: deletedAt, contacts: contacts);

  Future<List<String>> names({bool onlyActive = false, bool withDeleted = false}) async =>
      (await source.fetchAll(onlyActive: onlyActive, withDeleted: withDeleted)).map((c) => c.name).toList();

  // обидва шляхи читання контактів мають давати однаковий результат
  // (якщо SQLite на машині без JSON-функцій, залиш лише false)
  for (final json in [true, false]) {
    group('contacts (json: $json)', () {
      setUp(() async {
        sqflite = await openTestDatabase([ClientDataModule()]);
        await sqflite.db.delete(ClientSchema.tableName); // демо-дані; контакти видаляються каскадом
        source = ClientSqfliteDataSource(sqflite, jsonSupported: json);
      });
      tearDown(() => sqflite.close());

      test('LEFT JOIN: a client without contacts is returned with an empty list', () async {
        await source.insert(
          clientDto(
            name: 'A',
            contacts: const [
              ClientContactDto(type: 'telegram', value: '@a'),
              ClientContactDto(type: 'email', value: 'a@b.c'),
            ],
          ),
        );
        await source.insert(clientDto(name: 'B', contacts: const []));

        final list = await source.fetchAll(withContacts: true);

        expect(list.map((c) => c.name), ['A', 'B']);
        expect(list[0].contacts!.map((c) => c.type), ['telegram', 'email']);
        expect(list[1].contacts, isEmpty);
      });

      test('without withContacts the contacts are not loaded (null)', () async {
        final id = await source.insert(
          clientDto(
            contacts: const [ClientContactDto(type: 'email', value: 'a@b.c')],
          ),
        );

        expect((await source.fetchById(id)).contacts, isNull);
        expect((await source.fetchById(id, withContacts: true)).contacts, hasLength(1));
      });

      test('update: contacts == null keeps them, [] clears them', () async {
        final id = await source.insert(
          clientDto(
            contacts: const [ClientContactDto(type: 'telegram', value: '@a')],
          ),
        );

        await source.update(clientDto(id: id, name: 'Renamed')); // contacts: null
        expect((await source.fetchById(id, withContacts: true)).contacts, hasLength(1));

        await source.update(clientDto(id: id, name: 'Renamed', contacts: const []));
        expect((await source.fetchById(id, withContacts: true)).contacts, isEmpty);
      });
    });
  }

  group('filters and delete', () {
    setUp(() async {
      sqflite = await openTestDatabase([ClientDataModule()]);
      await sqflite.db.delete(ClientSchema.tableName);
      source = ClientSqfliteDataSource(sqflite, jsonSupported: false);
    });
    tearDown(() => sqflite.close());

    test('onlyActive and withDeleted', () async {
      await source.insert(clientDto(name: 'Active'));
      await source.insert(clientDto(name: 'Inactive', isActive: false));
      await source.insert(clientDto(name: 'Deleted', deletedAt: 1700000000000));

      expect(await names(onlyActive: true), ['Active']);
      expect(await names(), ['Active', 'Inactive']);
      expect(await names(withDeleted: true), ['Active', 'Deleted', 'Inactive']);
    });

    test('hard delete removes contacts (ON DELETE CASCADE)', () async {
      final id = await source.insert(
        clientDto(
          contacts: const [ClientContactDto(type: 'email', value: 'a@b.c')],
        ),
      );

      await source.delete(id);

      final left = Sqflite.firstIntValue(
        await sqflite.db.rawQuery('SELECT COUNT(*) FROM ${ClientContactSchema.tableName}'),
      );
      expect(left, 0);
    });
  });
}
