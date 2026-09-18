import 'dart:async';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

abstract class AbstractSqfliteProvider {
  String get databaseName;

  int get databaseVersion => 1;

  Database? _database;
  Future<Database>? _opening;

  Future<Database> get database async {
    final existing = _database;

    if (existing?.isOpen ?? false) {
      return existing!;
    }

    return _opening ??= _openDatabase();
  }

  Future<Database> _openDatabase() async {
    try {
      final path = join(await getDatabasesPath(), databaseName);

      _database = await openDatabase(
        path,
        version: databaseVersion,
        onConfigure: onConfigure,
        onCreate: onCreate,
        onUpgrade: onUpgrade,
        onDowngrade: onDowngrade,
        onOpen: onOpen,
      );

      return _database!;
    } finally {
      _opening = null;
    }
  }

  FutureOr<void> onConfigure(Database db) async {}

  FutureOr<void> onCreate(Database db, int version);

  FutureOr<void> onUpgrade(Database db, int oldVersion, int newVersion) async => {};

  FutureOr<void> onDowngrade(Database db, int oldVersion, int newVersion) async => {};

  FutureOr<void> onOpen(Database db) async => {};

  Future<void> destructor() async {
    await _database?.close();
    _database = null;
  }
}
