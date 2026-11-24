import 'package:meta/meta.dart';
import 'package:sqflite/sqflite.dart';

import 'package:work_schedule/src/core/data/providers/sqflite/database_registry.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/mixins/soft_delete_sql.dart';

abstract class BaseDao with SoftDeleteSqlMixin {
  String get tableName;

  @protected
  Future<Database> get db => DatabaseRegistry.instance.database;
}
