import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:work_schedule/src/core/data/bootstrap/data_module.dart';
import 'package:work_schedule/src/core/data/bootstrap/sqflite_schema_migrator.dart';

class _Module extends DataModule {
  @override
  final String uName;
  final List<SqfliteMigration> migrations;

  const _Module(this.uName, this.migrations);

  @override
  List<SqfliteMigration> get sqfliteMigrations => migrations;
}

void main() {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  late Database db;

  setUp(() async => db = await openDatabase(inMemoryDatabasePath, singleInstance: false));
  tearDown(() => db.close());

  // припущення: мігратор тримає версії в таблиці schema_modules (name, version)
  Future<int?> versionOf(String name) async =>
      Sqflite.firstIntValue(await db.rawQuery('SELECT version FROM schema_modules WHERE name = ?', [name]));

  Future<bool> tableExists(String name) async =>
      (await db.rawQuery("SELECT name FROM sqlite_master WHERE type = 'table' AND name = ?", [name])).isNotEmpty;

  test('applies migrations in order and records the version', () async {
    final module = _Module('m', [
      (db) => db.execute('CREATE TABLE a (id INTEGER)'),
      (db) => db.execute('ALTER TABLE a ADD COLUMN x TEXT'),
    ]);

    await SqfliteSchemaMigrator([module]).run(db);

    expect(await versionOf('m'), 2);
    expect(await tableExists('a'), isTrue);
  });

  test('second run applies nothing', () async {
    var calls = 0;
    final module = _Module('m', [(db) async => calls++]);

    await SqfliteSchemaMigrator([module]).run(db);
    await SqfliteSchemaMigrator([module]).run(db);

    expect(calls, 1);
  });

  test('after the list grows only the new migrations run (append-only)', () async {
    final log = <String>[];
    await SqfliteSchemaMigrator([
      _Module('m', [(db) async => log.add('v1')]),
    ]).run(db);
    await SqfliteSchemaMigrator([
      _Module('m', [(db) async => log.add('v1'), (db) async => log.add('v2')]),
    ]).run(db);

    expect(log, ['v1', 'v2']);
    expect(await versionOf('m'), 2);
  });

  test('modules run in list order', () async {
    final first = _Module('first', [(db) => db.execute('CREATE TABLE base (id INTEGER)')]);
    final second = _Module('second', [(db) => db.execute('CREATE TABLE child (base_id INTEGER REFERENCES base(id))')]);

    await SqfliteSchemaMigrator([first, second]).run(db); // не кидає: base вже існує

    expect(await versionOf('second'), 1);
  });

  test('a failing migration rolls the module back and is retried next time', () async {
    final broken = _Module('m', [
      (db) async {
        await db.execute('CREATE TABLE half_done (id INTEGER)');
        throw StateError('boom');
      },
    ]);

    await expectLater(SqfliteSchemaMigrator([broken]).run(db), throwsA(isA<StateError>()));

    expect(await tableExists('half_done'), isFalse);
    expect(await versionOf('m'), isNull);
  });
}
