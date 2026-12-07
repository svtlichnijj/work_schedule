import 'dart:async';

import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:work_schedule/src/core/data/bootstrap/data_module.dart';
import 'package:work_schedule/src/core/data/bootstrap/sqflite_schema_migrator.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/abstract_sqflite_provider.dart';
import 'package:work_schedule/src/core/data/schemas/database_tables.dart';

/// Викликати один раз на початку main() у файлі з інтеграційними тестами.
void initSqfliteForTests() {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
}

/// Підміна AbstractSqfliteProvider: віддає готову БД у пам'яті, файлів на диску не створює.
class InMemorySqfliteProvider extends AbstractSqfliteProvider {
  final Database db;

  InMemorySqfliteProvider(this.db);

  @override
  String get databaseName => 'in_memory';

  @override
  Future<Database> get database async => db;

  @override
  FutureOr<void> onCreate(Database db, int version) {}

  Future<void> close() => db.close();
}

/// Нова порожня БД + мінімальні core-таблиці (потрібні для FK) + міграції [modules].
/// Увага: міграції модулів включають демо-дані, тести мають очистити їх у setUp.
Future<InMemorySqfliteProvider> openTestDatabase(List<DataModule> modules) async {
  final db = await openDatabase(
    inMemoryDatabasePath,
    singleInstance: false, // кожен виклик це окрема БД
    onConfigure: (db) => db.execute('PRAGMA foreign_keys = ON'),
  );

  await db.execute('CREATE TABLE ${DatabaseTables.employees} (id INTEGER PRIMARY KEY, name TEXT)');
  await db.execute('CREATE TABLE ${DatabaseTables.services} (id INTEGER PRIMARY KEY, name TEXT)');

  for (var id = 1; id <= 9; id++) {
    await db.insert(DatabaseTables.employees, {'id': id, 'name': 'Employee $id'});
  }

  for (var id = 1; id <= 3; id++) {
    await db.insert(DatabaseTables.services, {'id': id, 'name': 'Service $id'});
  }

  await SqfliteSchemaMigrator(modules).run(db);

  return InMemorySqfliteProvider(db);
}
