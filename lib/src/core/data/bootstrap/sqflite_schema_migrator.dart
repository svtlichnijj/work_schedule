import 'package:sqflite/sqflite.dart';
import 'package:work_schedule/src/core/data/bootstrap/data_module.dart';

class SqfliteSchemaMigrator {
  static const _table = 'schema_modules';
  final List<DataModule> _modules;

  const SqfliteSchemaMigrator(this._modules);

  Future<void> run(Database db) async {
    await db.execute('CREATE TABLE IF NOT EXISTS $_table (name TEXT PRIMARY KEY, version INTEGER NOT NULL)');

    for (final module in _modules) {
      await db.transaction((txn) async {
        final rows = await txn.query(_table, where: 'name = ?', whereArgs: [module.uName]);
        final applied = rows.isEmpty ? 0 : rows.first['version'] as int;

        for (var v = applied; v < module.sqfliteMigrations.length; v++) {
          await module.sqfliteMigrations[v](txn);
        }

        await txn.insert(_table, {
          'name': module.uName,
          'version': module.sqfliteMigrations.length,
        }, conflictAlgorithm: ConflictAlgorithm.replace);
      });
    }
  }
}
