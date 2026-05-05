import 'dart:async';

import 'package:sqflite/sqflite.dart';
import 'package:work_schedule/src/core/data/dtos/employee_dto.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/mixins/soft_delete_sql.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/specialty_dao.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/work_schedule_sqflite_dao.dart';
import 'package:work_schedule/src/core/data/schemas/employee_field_sqlite.dart';
import 'package:work_schedule/src/core/data/schemas/specialty_field_sqlite.dart';

class EmployeeDao extends WorkScheduleSqfliteDao {
  @override
  String get tableName => 'employees_table';
  final StreamController<List<EmployeeDto>> _streamController = StreamController.broadcast();

  static final EmployeeDao _instance = EmployeeDao._();

  factory EmployeeDao() {
    return _instance;
  }

  EmployeeDao._();

  Future<Database> get db async => await _instance.database;

  List<Map<String, dynamic>> _getEmployeesMap() {
    return [
      {
        EmployeeFieldSqlite.id.withAlias: 1,
        EmployeeFieldSqlite.name.withAlias: 'Ann',
        EmployeeFieldSqlite.specialtyId.withAlias: 1,
        SpecialtyFieldSqlite.id.withAlias: 1,
        SpecialtyFieldSqlite.name.withAlias: 'Beautician'
      },
      {
        EmployeeFieldSqlite.id.withAlias: 2,
        EmployeeFieldSqlite.name.withAlias: 'Lisa',
        EmployeeFieldSqlite.specialtyId.withAlias: 2,
        SpecialtyFieldSqlite.id.withAlias: 2,
        SpecialtyFieldSqlite.name.withAlias: 'Manicure'
      },
      {
        EmployeeFieldSqlite.id.withAlias: 3,
        EmployeeFieldSqlite.name.withAlias: 'Sony',
        EmployeeFieldSqlite.specialtyId.withAlias: 3,
        SpecialtyFieldSqlite.id.withAlias: 3,
        SpecialtyFieldSqlite.name.withAlias: 'Masseur'
      },
      {
        EmployeeFieldSqlite.id.withAlias: 4,
        EmployeeFieldSqlite.name.withAlias: 'Ann2',
        EmployeeFieldSqlite.specialtyId.withAlias: 3,
        SpecialtyFieldSqlite.id.withAlias: 3,
        SpecialtyFieldSqlite.name.withAlias: 'Masseur'
      },
      {
        EmployeeFieldSqlite.id.withAlias: 5,
        EmployeeFieldSqlite.name.withAlias: 'Lisa2',
        EmployeeFieldSqlite.specialtyId.withAlias: 1,
        SpecialtyFieldSqlite.id.withAlias: 1,
        SpecialtyFieldSqlite.name.withAlias: 'Beautician'
      },
      {
        EmployeeFieldSqlite.id.withAlias: 6,
        EmployeeFieldSqlite.name.withAlias: 'Sony2',
        EmployeeFieldSqlite.specialtyId.withAlias: 2,
        SpecialtyFieldSqlite.id.withAlias: 2,
        SpecialtyFieldSqlite.name.withAlias: 'Manicure'
      },
      {
        EmployeeFieldSqlite.id.withAlias: 7,
        EmployeeFieldSqlite.name.withAlias: 'Ann3',
        EmployeeFieldSqlite.specialtyId.withAlias: 2,
        SpecialtyFieldSqlite.id.withAlias: 2,
        SpecialtyFieldSqlite.name.withAlias: 'Manicure'
      },
      {
        EmployeeFieldSqlite.id.withAlias: 8,
        EmployeeFieldSqlite.name.withAlias: 'Lisa3',
        EmployeeFieldSqlite.specialtyId.withAlias: 3,
        SpecialtyFieldSqlite.id.withAlias: 3,
        SpecialtyFieldSqlite.name.withAlias: 'Masseur'
      },
      {
        EmployeeFieldSqlite.id.withAlias: 9,
        EmployeeFieldSqlite.name.withAlias: 'Sony3',
        EmployeeFieldSqlite.specialtyId.withAlias: 1,
        SpecialtyFieldSqlite.id.withAlias: 1,
        SpecialtyFieldSqlite.name.withAlias: 'Beautician'
      },
    ];
  }

  Future createTable(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableName (
        ${EmployeeFieldSqlite.id.key} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${EmployeeFieldSqlite.name.key} TEXT NOT NULL,
        ${EmployeeFieldSqlite.specialtyId.key} INTEGER NOT NULL,
        $rowCreateSoftDeleteColumn,
        FOREIGN KEY (${EmployeeFieldSqlite.specialtyId.key}) REFERENCES ${SpecialtyDao().tableName} (${SpecialtyFieldSqlite.id.key})
          ON DELETE NO ACTION ON UPDATE NO ACTION
      );
    ''');

    await fillEmployees(databaseIn: db);
  }

  Future<List<List<Object?>>> fillEmployees({Database? databaseIn}) async {
    Set<EmployeeDto> employees = {};
    _getEmployeesMap().forEach((Map<String, dynamic> employeeMap) {
      employees.add(EmployeeDto.fromMapWithSpecialty(employeeMap));
    });
    List<List<Object?>> result = await insertBatchEmployees(employees, databaseIn: databaseIn);

    return result;
  }

  Future<void> _notifyListeners() async {
    final employees = await fetchEmployeesWithSpecialties();

    if (!_streamController.isClosed) {
      _streamController.add(employees);
    }
  }

  Future<int> insertEmployee(EmployeeDto employee) async {
    final id = await (await db).insert(tableName, employee.toMap());

    _notifyListeners();
    return id;
  }

  Future<List<List<Object?>>> insertBatchEmployees(Set<EmployeeDto> employees, {Database? databaseIn}) async {
    Database db = databaseIn ?? await this.db;
    List<List<Object?>> results = [];
    db.transaction((txn) async {
      Batch batch = txn.batch();
      for (EmployeeDto employee in employees) {
        batch.insert(tableName, employee.toMap());
      }

      results.add(await batch.commit(noResult: false));
    });

    _notifyListeners();
    return results;
  }

  Stream<List<EmployeeDto>> getStreamOfEmployees({String? name}) {
    fetchEmployeesWithSpecialties(nameLike: name).then((employees) => _streamController.add(employees));

    return _streamController.stream;
  }

  Future<List<EmployeeDto>> getEmployees({
    String? nameLike,
    bool withDeleted = false,
    int? limitIn = 100,
    String? orderByIn = 'id DESC',
  }) async {
    final List<Map<String, dynamic>> result;
    String whereString = ' 1=1 ';
    List whereList = [];

    if (nameLike != null && nameLike.isNotEmpty) {
      whereString = '${EmployeeFieldSqlite.name.key} LIKE ?';
      whereList.add("%$nameLike%");
    }

    if (!withDeleted) {
      whereString += whereString.isEmpty ? ' ' : ' AND ';
      whereString += SoftDeleteSqlMixin.onWhereNotDeleted();
    }

    result = await (await db).query(
      tableName,
      where: whereString,
      whereArgs: whereList,
      limit: limitIn,
      orderBy: orderByIn,
    );

    return List.generate(result.length, (i) => EmployeeDto.fromMap(result[i]));
  }

  String _querySelectWithSpecialties() {
    return '''
      SELECT 
        ${EmployeeFieldSqlite.id.withAlias} AS '${EmployeeFieldSqlite.id.withAlias}',
        ${EmployeeFieldSqlite.name.withAlias} AS '${EmployeeFieldSqlite.name.withAlias}',
        ${EmployeeFieldSqlite.specialtyId.withAlias} AS '${EmployeeFieldSqlite.specialtyId.withAlias}',
        ${EmployeeFieldSqlite.deletedAt.withAlias} AS '${EmployeeFieldSqlite.deletedAt.withAlias}',
        ${SpecialtyFieldSqlite.id.withAlias} AS '${SpecialtyFieldSqlite.id.withAlias}',
        ${SpecialtyFieldSqlite.name.withAlias} AS '${SpecialtyFieldSqlite.name.withAlias}',
        ${SpecialtyFieldSqlite.deletedAt.withAlias} AS '${SpecialtyFieldSqlite.deletedAt.withAlias}'
        FROM $tableName AS ${EmployeeFieldSqlite.alias}
      INNER JOIN ${SpecialtyDao().tableName} AS ${SpecialtyFieldSqlite.alias}
        ON ${EmployeeFieldSqlite.specialtyId.withAlias} = ${SpecialtyFieldSqlite.id.withAlias}
    ''';
  }

  Future<List<EmployeeDto>> fetchEmployeesWithSpecialties({
    String? nameLike,
    bool withDeleted = false,
  }) async {
    String rawQuery = _querySelectWithSpecialties();
    List arguments = [];

    if (nameLike != null && nameLike.isNotEmpty) {
      rawQuery += ''' AND ${EmployeeFieldSqlite.name.key} LIKE ?
      ''';
      arguments.add(nameLike);
    }

    if (!withDeleted) {
      rawQuery += ''' WHERE ${SoftDeleteSqlMixin.onWhereNotDeleted(alias: EmployeeFieldSqlite.alias)}
      ''';
    }

    final List<Map<String, dynamic>> maps = await (await db).rawQuery(rawQuery, arguments);

    return List.generate(maps.length, (i) => EmployeeDto.fromMapWithSpecialty(maps[i]));
  }

  Future<EmployeeDto> getEmployee(int employeeId) async {
    final map = await (await db).query(
      tableName,
      where: '${SoftDeleteSqlMixin.onWhereNotDeleted()} AND ${EmployeeFieldSqlite.id.key} = ?',
      whereArgs: [employeeId],
    );

    if (map.isEmpty) {
      throw StateError('Employee with id=$employeeId not found or soft-deleted');
    }

    return EmployeeDto.fromMap(map.last);
  }

  Future<EmployeeDto> getEmployeeWithSpecialty(int employeeId) async {
    String rawQuery = '''
      ${_querySelectWithSpecialties()}
      WHERE ${EmployeeFieldSqlite.id.withAlias} = ?
    ''';
    final List<Map<String, dynamic>> map = await (await db).rawQuery(rawQuery, [employeeId]);

    return EmployeeDto.fromMapWithSpecialty(map.last);
  }

  Future<EmployeeDto> updateEmployee(EmployeeDto employee) async {
    await (await db).update(
      tableName,
      employee.toMap(),
      where: '${EmployeeFieldSqlite.id.key} = ?',
      whereArgs: [employee.id],
    );

    _notifyListeners();
    return employee;
  }

  Future<void> softDeleteEmployee(int employeeId) async {
    await (await db).update(
      tableName,
      {SoftDeleteSqlMixin.columnDeletedAt: DateTime.now().millisecondsSinceEpoch},
      where: '${EmployeeFieldSqlite.id.key} = ?',
      whereArgs: [employeeId],
    );
    _notifyListeners();
  }

  Future<void> restoreEmployee(int employeeId) async {
    await (await db).update(
      tableName,
      {SoftDeleteSqlMixin.columnDeletedAt: null},
      where: '${EmployeeFieldSqlite.id.key} = ?',
      whereArgs: [employeeId],
    );
    _notifyListeners();
  }

  Future<void> deleteEmployee(int employeeId) async {
    await (await db).delete(
      tableName,
      where: '${EmployeeFieldSqlite.id.key} = ?',
      whereArgs: [employeeId],
    );
    _notifyListeners();
  }

  void dispose() {
    _streamController.close();
    dispose();
  }
}
