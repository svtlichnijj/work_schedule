import 'dart:async';

import 'package:sqflite/sqflite.dart';

import 'package:work_schedule/src/core/data/dtos/employee_dto.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/base_dao.dart';
import 'package:work_schedule/src/core/data/schemas/database_tables.dart';
import 'package:work_schedule/src/core/data/schemas/employee_field_sqflite.dart';
import 'package:work_schedule/src/core/data/schemas/specialty_field_sqflite.dart';

class EmployeeDao extends BaseDao {
  @override
  String get tableName => DatabaseTables.employees;
  final StreamController<List<EmployeeDto>> _streamController = StreamController.broadcast();

  List<Map<String, dynamic>> _getEmployeesMap() {
    return [
      {
        EmployeeFieldSqflite.id.withAlias: 1,
        EmployeeFieldSqflite.name.withAlias: 'Ann',
        EmployeeFieldSqflite.specialtyId.withAlias: 1,
        SpecialtyFieldSqflite.id.withAlias: 1,
        SpecialtyFieldSqflite.name.withAlias: 'Beautician',
      },
      {
        EmployeeFieldSqflite.id.withAlias: 2,
        EmployeeFieldSqflite.name.withAlias: 'Lisa',
        EmployeeFieldSqflite.specialtyId.withAlias: 2,
        SpecialtyFieldSqflite.id.withAlias: 2,
        SpecialtyFieldSqflite.name.withAlias: 'Manicure',
      },
      {
        EmployeeFieldSqflite.id.withAlias: 3,
        EmployeeFieldSqflite.name.withAlias: 'Sony',
        EmployeeFieldSqflite.specialtyId.withAlias: 3,
        SpecialtyFieldSqflite.id.withAlias: 3,
        SpecialtyFieldSqflite.name.withAlias: 'Masseur',
      },
      {
        EmployeeFieldSqflite.id.withAlias: 4,
        EmployeeFieldSqflite.name.withAlias: 'Ann2',
        EmployeeFieldSqflite.specialtyId.withAlias: 3,
        SpecialtyFieldSqflite.id.withAlias: 3,
        SpecialtyFieldSqflite.name.withAlias: 'Masseur',
      },
      {
        EmployeeFieldSqflite.id.withAlias: 5,
        EmployeeFieldSqflite.name.withAlias: 'Lisa2',
        EmployeeFieldSqflite.specialtyId.withAlias: 1,
        SpecialtyFieldSqflite.id.withAlias: 1,
        SpecialtyFieldSqflite.name.withAlias: 'Beautician',
      },
      {
        EmployeeFieldSqflite.id.withAlias: 6,
        EmployeeFieldSqflite.name.withAlias: 'Sony2',
        EmployeeFieldSqflite.specialtyId.withAlias: 2,
        SpecialtyFieldSqflite.id.withAlias: 2,
        SpecialtyFieldSqflite.name.withAlias: 'Manicure',
      },
      {
        EmployeeFieldSqflite.id.withAlias: 7,
        EmployeeFieldSqflite.name.withAlias: 'Ann3',
        EmployeeFieldSqflite.specialtyId.withAlias: 2,
        SpecialtyFieldSqflite.id.withAlias: 2,
        SpecialtyFieldSqflite.name.withAlias: 'Manicure',
      },
      {
        EmployeeFieldSqflite.id.withAlias: 8,
        EmployeeFieldSqflite.name.withAlias: 'Lisa3',
        EmployeeFieldSqflite.specialtyId.withAlias: 3,
        SpecialtyFieldSqflite.id.withAlias: 3,
        SpecialtyFieldSqflite.name.withAlias: 'Masseur',
      },
      {
        EmployeeFieldSqflite.id.withAlias: 9,
        EmployeeFieldSqflite.name.withAlias: 'Sony3',
        EmployeeFieldSqflite.specialtyId.withAlias: 1,
        SpecialtyFieldSqflite.id.withAlias: 1,
        SpecialtyFieldSqflite.name.withAlias: 'Beautician',
      },
    ];
  }

  Future createTable(Database db) async {
    await db.execute('''
      CREATE TABLE $tableName (
        ${EmployeeFieldSqflite.id.key} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${EmployeeFieldSqflite.name.key} TEXT NOT NULL,
        ${EmployeeFieldSqflite.specialtyId.key} INTEGER NOT NULL,
        $rowCreateSoftDeleteColumn,
        FOREIGN KEY (${EmployeeFieldSqflite.specialtyId.key}) REFERENCES ${DatabaseTables.specialties} (${SpecialtyFieldSqflite.id.key})
          ON DELETE NO ACTION ON UPDATE NO ACTION
      );
    ''');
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
    await db.transaction((txn) async {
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
      whereString = '${EmployeeFieldSqflite.name.key} LIKE ?';
      whereList.add("%$nameLike%");
    }

    if (!withDeleted) {
      whereString += whereString.isEmpty ? ' ' : ' AND ';
      whereString += onWhereNotDeleted();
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
        ${EmployeeFieldSqflite.id.withAlias} AS '${EmployeeFieldSqflite.id.withAlias}',
        ${EmployeeFieldSqflite.name.withAlias} AS '${EmployeeFieldSqflite.name.withAlias}',
        ${EmployeeFieldSqflite.specialtyId.withAlias} AS '${EmployeeFieldSqflite.specialtyId.withAlias}',
        ${EmployeeFieldSqflite.deletedAt.withAlias} AS '${EmployeeFieldSqflite.deletedAt.withAlias}',
        ${SpecialtyFieldSqflite.id.withAlias} AS '${SpecialtyFieldSqflite.id.withAlias}',
        ${SpecialtyFieldSqflite.name.withAlias} AS '${SpecialtyFieldSqflite.name.withAlias}',
        ${SpecialtyFieldSqflite.deletedAt.withAlias} AS '${SpecialtyFieldSqflite.deletedAt.withAlias}'
        FROM $tableName AS ${EmployeeFieldSqflite.alias}
      INNER JOIN ${DatabaseTables.specialties} AS ${SpecialtyFieldSqflite.alias}
        ON ${EmployeeFieldSqflite.specialtyId.withAlias} = ${SpecialtyFieldSqflite.id.withAlias}
    ''';
  }

  Future<List<EmployeeDto>> fetchEmployeesWithSpecialties({String? nameLike, bool withDeleted = false}) async {
    String rawQuery = _querySelectWithSpecialties();
    List arguments = [];

    if (nameLike != null && nameLike.isNotEmpty) {
      rawQuery += ''' AND ${EmployeeFieldSqflite.name.key} LIKE ?
      ''';
      arguments.add('%$nameLike%');
    }

    if (!withDeleted) {
      rawQuery += ''' WHERE ${onWhereNotDeleted(alias: EmployeeFieldSqflite.alias)}
      ''';
    }

    final List<Map<String, dynamic>> maps = await (await db).rawQuery(rawQuery, arguments);

    return List.generate(maps.length, (i) => EmployeeDto.fromMapWithSpecialty(maps[i]));
  }

  Future<EmployeeDto> getEmployee(int employeeId) async {
    final map = await (await db).query(
      tableName,
      where: '${onWhereNotDeleted()} AND ${EmployeeFieldSqflite.id.key} = ?',
      whereArgs: [employeeId],
    );

    if (map.isEmpty) {
      throw StateError('Employee with id=$employeeId not found or soft-deleted');
    }

    return EmployeeDto.fromMap(map.last);
  }

  Future<EmployeeDto> getEmployeeWithSpecialty(int employeeId) async {
    String rawQuery =
        '''
      ${_querySelectWithSpecialties()}
      WHERE ${EmployeeFieldSqflite.id.withAlias} = ?
    ''';
    final List<Map<String, dynamic>> map = await (await db).rawQuery(rawQuery, [employeeId]);

    return EmployeeDto.fromMapWithSpecialty(map.last);
  }

  Future<EmployeeDto> updateEmployee(EmployeeDto employee) async {
    await (await db).update(
      tableName,
      employee.toMap(),
      where: '${EmployeeFieldSqflite.id.key} = ?',
      whereArgs: [employee.id],
    );

    _notifyListeners();
    return employee;
  }

  Future<void> softDeleteEmployee(int employeeId) async {
    await (await db).update(
      tableName,
      {columnDeletedAt: DateTime.now().millisecondsSinceEpoch},
      where: '${EmployeeFieldSqflite.id.key} = ?',
      whereArgs: [employeeId],
    );
    _notifyListeners();
  }

  Future<void> restoreEmployee(int employeeId) async {
    await (await db).update(
      tableName,
      {columnDeletedAt: null},
      where: '${EmployeeFieldSqflite.id.key} = ?',
      whereArgs: [employeeId],
    );
    _notifyListeners();
  }

  Future<void> deleteEmployee(int employeeId) async {
    await (await db).delete(tableName, where: '${EmployeeFieldSqflite.id.key} = ?', whereArgs: [employeeId]);
    _notifyListeners();
  }

  void dispose() {
    _streamController.close();
  }
}
