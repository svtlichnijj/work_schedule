import 'package:sqflite/sqflite.dart';

import 'package:work_schedule/src/core/data/dtos/service_dto.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/base_dao.dart';
import 'package:work_schedule/src/core/data/schemas/database_tables.dart';
import 'package:work_schedule/src/core/data/schemas/service_field_sqflite.dart';

class ServiceDao extends BaseDao {
  @override
  String get tableName => DatabaseTables.services;

  List<Map<String, dynamic>> _getServicesMap() {
    return [
      {ServiceFieldSqflite.id.key: 1, ServiceFieldSqflite.name.key: 'Hour', ServiceFieldSqflite.duration.key: 3600},
      {
        ServiceFieldSqflite.id.key: 2,
        ServiceFieldSqflite.name.key: 'Half-hour',
        ServiceFieldSqflite.duration.key: 1800,
      },
      {
        ServiceFieldSqflite.id.key: 3,
        ServiceFieldSqflite.name.key: 'Three-hour',
        ServiceFieldSqflite.duration.key: 10800,
      },
    ];
  }

  Future createTable(Database db) async {
    await db.execute('''
      CREATE TABLE $tableName (
        ${ServiceFieldSqflite.id.key} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${ServiceFieldSqflite.name.key} TEXT NOT NULL UNIQUE,
        ${ServiceFieldSqflite.duration.key} INT UNSIGNED NOT NULL DEFAULT '0',
        $rowCreateSoftDeleteColumn
      );
    ''');
  }

  Future<List<List<Object?>>> fillServices({Database? databaseIn}) async {
    Set<ServiceDto> services = {};
    _getServicesMap().forEach((Map<String, dynamic> employeeMap) {
      services.add(ServiceDto.fromMap(employeeMap));
    });
    List<List<Object?>> result = await insertBatchServices(services, databaseIn: databaseIn);

    return result;
  }

  Future<int> insertService(ServiceDto service) async {
    return await (await db).insert(tableName, service.toMap());
  }

  Future<List<List<Object?>>> insertBatchServices(Set<ServiceDto> services, {Database? databaseIn}) async {
    Database db = databaseIn ?? await this.db;
    List<List<Object?>> results = [];
    await db.transaction((txn) async {
      Batch batch = txn.batch();
      for (ServiceDto service in services) {
        batch.insert(tableName, service.toMap());
      }

      results.add(await batch.commit(noResult: false));
    });

    return results;
  }

  Future<List<ServiceDto>> getServices({
    String? nameLike,
    bool withDeleted = false,
    int? limitIn = 100,
    String? orderByIn = 'id DESC',
  }) async {
    final List<Map<String, dynamic>> result;
    String whereString = ' 1=1 ';
    List whereList = [];

    if (nameLike != null && nameLike.isNotEmpty) {
      whereString = '${ServiceFieldSqflite.name.key} LIKE ?';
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

    return List.generate(result.length, (i) => ServiceDto.fromMap(result[i]));
  }

  Future<ServiceDto> getService(int serviceId) async {
    final List<Map<String, dynamic>> map = await (await db).query(
      tableName,
      where: '${onWhereNotDeleted()} AND ${ServiceFieldSqflite.id.key} = ?',
      whereArgs: [serviceId],
    );

    return ServiceDto.fromMap(map.last);
  }

  Future<ServiceDto> updateService(ServiceDto service) async {
    await (await db).update(
      tableName,
      service.toMap(),
      where: '${ServiceFieldSqflite.id.key} = ?',
      whereArgs: [service.id],
    );

    return service;
  }

  Future<void> softDeleteService(int serviceId) async {
    await (await db).update(
      tableName,
      {columnDeletedAt: DateTime.now().millisecondsSinceEpoch},
      where: '${ServiceFieldSqflite.id.key} = ?',
      whereArgs: [serviceId],
    );
  }

  Future<void> softRestoreService(int serviceId) async {
    await (await db).update(
      tableName,
      {columnDeletedAt: null},
      where: '${ServiceFieldSqflite.id.key} = ?',
      whereArgs: [serviceId],
    );
  }

  Future<void> deleteService(int serviceId) async {
    await (await db).delete(tableName, where: '${ServiceFieldSqflite.id.key} = ?', whereArgs: [serviceId]);
  }
}
