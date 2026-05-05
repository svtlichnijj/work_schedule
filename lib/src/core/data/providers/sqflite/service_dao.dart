import 'package:sqflite/sqflite.dart';
import 'package:work_schedule/src/core/data/dtos/service_dto.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/mixins/soft_delete_sql.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/work_schedule_sqflite_dao.dart';
import 'package:work_schedule/src/core/data/schemas/service_field_sqlite.dart';

class ServiceDao extends WorkScheduleSqfliteDao {
  @override
  String get tableName => 'services_table';

  static final ServiceDao _instance = ServiceDao._();

  factory ServiceDao() {
    return _instance;
  }

  ServiceDao._();

  Future<Database> get db async => await _instance.database;

  List<Map<String, dynamic>> _getServicesMap() {
    return [
      {ServiceFieldSqlite.id.key: 1, ServiceFieldSqlite.name.key: 'Hour', ServiceFieldSqlite.duration.key: 3600},
      {ServiceFieldSqlite.id.key: 2, ServiceFieldSqlite.name.key: 'Half-hour', ServiceFieldSqlite.duration.key: 1800},
      {ServiceFieldSqlite.id.key: 3, ServiceFieldSqlite.name.key: 'Three-hour', ServiceFieldSqlite.duration.key: 10800},
    ];
  }

  Future createTable(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableName (
        ${ServiceFieldSqlite.id.key} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${ServiceFieldSqlite.name.key} TEXT NOT NULL UNIQUE,
        ${ServiceFieldSqlite.duration.key} INT UNSIGNED NOT NULL DEFAULT '0',
        $rowCreateSoftDeleteColumn
      );
    ''');

    await fillServices(databaseIn: db);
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
    db.transaction((txn) async {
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
      whereString = '${ServiceFieldSqlite.name.key} LIKE ?';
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

    return List.generate(result.length, (i) => ServiceDto.fromMap(result[i]));
  }

  Future<ServiceDto> getService(int serviceId) async {
    final List<Map<String, dynamic>> map = await (await db).query(
      tableName,
      where: '${SoftDeleteSqlMixin.onWhereNotDeleted()} AND ${ServiceFieldSqlite.id.key} = ?',
      whereArgs: [serviceId],
    );

    return ServiceDto.fromMap(map.last);
  }

  Future<ServiceDto> updateService(ServiceDto service) async {
    await (await db).update(
      tableName,
      service.toMap(),
      where: '${ServiceFieldSqlite.id.key} = ?',
      whereArgs: [service.id],
    );

    return service;
  }

  Future<void> softDeleteService(int serviceId) async {
    await (await db).update(
      tableName,
      {SoftDeleteSqlMixin.columnDeletedAt: DateTime.now().millisecondsSinceEpoch},
      where: '${ServiceFieldSqlite.id.key} = ?',
      whereArgs: [serviceId],
    );
  }

  Future<void> softRestoreService(int serviceId) async {
    await (await db).update(
      tableName,
      {SoftDeleteSqlMixin.columnDeletedAt: null},
      where: '${ServiceFieldSqlite.id.key} = ?',
      whereArgs: [serviceId],
    );
  }

  Future<void> deleteService(int serviceId) async {
    await (await db).delete(
      tableName,
      where: '${ServiceFieldSqlite.id.key} = ?',
      whereArgs: [serviceId],
    );
  }
}
