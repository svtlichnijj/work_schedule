import 'package:sqflite/sqflite.dart';

import 'package:work_schedule/src/core/data/bootstrap/data_module.dart';
import 'package:work_schedule/src/core/data/bootstrap/sqflite_schema_migrator.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/abstract_sqflite_provider.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/employee_dao.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/service_dao.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/specialty_dao.dart';

class WorkScheduleSqfliteProvider extends AbstractSqfliteProvider {
  final List<DataModule> modules;

  WorkScheduleSqfliteProvider({this.modules = const []});

  @override
  String get databaseName => 'work_schedule.db';

  @override
  Future<void> onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  @override
  Future<void> onCreate(Database db, int version) async {
    final specialtyDao = SpecialtyDao();
    await specialtyDao.createTable(db);
    await specialtyDao.fillSpecialties(databaseIn: db);

    final employeeDao = EmployeeDao();
    await employeeDao.createTable(db);
    await employeeDao.fillEmployees(databaseIn: db);

    final serviceDao = ServiceDao();
    await serviceDao.createTable(db);
    await serviceDao.fillServices(databaseIn: db);
  }

  @override
  Future<void> onOpen(Database db) => SqfliteSchemaMigrator(modules).run(db);
}
