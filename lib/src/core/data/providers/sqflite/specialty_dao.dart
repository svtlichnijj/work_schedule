import 'dart:async';

import 'package:sqflite/sqflite.dart';
import 'package:work_schedule/src/core/data/dtos/specialty_dto.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/mixins/soft_delete_sql.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/work_schedule_sqflite_dao.dart';
import 'package:work_schedule/src/core/data/schemas/specialty_field_sqlite.dart';

class SpecialtyDao extends WorkScheduleSqfliteDao {
  @override
  String get tableName => 'specialties_table';
  final StreamController<List<SpecialtyDto>> _streamController = StreamController.broadcast();

  String? _currentNameFilter;
  bool _currentWithDeletedFilter = false;

  static final SpecialtyDao _instance = SpecialtyDao._();

  factory SpecialtyDao() {
    return _instance;
  }

  SpecialtyDao._();

  Future<Database> get db async => await _instance.database;

  List<Map<String, dynamic>> _getSpecialtiesMap() {
    return [
      {SpecialtyFieldSqlite.id.key: 1, SpecialtyFieldSqlite.name.key: 'Beautician'},
      {SpecialtyFieldSqlite.id.key: 2, SpecialtyFieldSqlite.name.key: 'Manicure'},
      {SpecialtyFieldSqlite.id.key: 3, SpecialtyFieldSqlite.name.key: 'Masseur'},
    ];
  }

  Future createTable(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableName (
        ${SpecialtyFieldSqlite.id.key} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${SpecialtyFieldSqlite.name.key} TEXT NOT NULL UNIQUE,
        $rowCreateSoftDeleteColumn
      );
    ''');

    await fillSpecialties(databaseIn: db);
  }

  Future<List<List<Object?>>> fillSpecialties({Database? databaseIn}) async {
    Set<SpecialtyDto> specialties = {};
    _getSpecialtiesMap().forEach((Map<String, dynamic> employeeMap) {
      specialties.add(SpecialtyDto.fromMap(employeeMap));
    });
    List<List<Object?>> result = await insertBatchSpecialties(specialties, databaseIn: databaseIn);

    return result;
  }

  Future<void> _internalRefresh() async {
    final specialties = await getSpecialties(nameLike: _currentNameFilter, withDeleted: _currentWithDeletedFilter);

    if (!_streamController.isClosed) {
      _streamController.add(specialties);
    }
  }

  Future<int> insertSpecialty(SpecialtyDto specialty) async {
    final id = await (await db).insert(tableName, specialty.toMap());

    _internalRefresh();
    return id;
  }

  Future<List<List<Object?>>> insertBatchSpecialties(Set<SpecialtyDto> specialties, {Database? databaseIn}) async {
    Database db = databaseIn ?? await this.db;
    List<List<Object?>> results = [];
    db.transaction((txn) async {
      Batch batch = txn.batch();
      for (SpecialtyDto specialty in specialties) {
        batch.insert(tableName, specialty.toMap());
      }

      results.add(await batch.commit(noResult: false));
    });

    _internalRefresh();
    return results;
  }

  Future<void> forceRefresh({String? name, bool withDeleted = false}) async {
    _currentNameFilter = name;
    _currentWithDeletedFilter = withDeleted;

    await _internalRefresh();
  }

  Stream<List<SpecialtyDto>> getStreamOfSpecialties({String? name, bool withDeleted = false}) {
    forceRefresh(name: name, withDeleted: withDeleted);

    return _streamController.stream;
  }

  Future<List<SpecialtyDto>> getSpecialties({
    String? nameLike,
    bool withDeleted = false,
    int? limitIn = 100,
    String? orderByIn = 'id DESC',
  }) async {
    final List<Map<String, dynamic>> result;
    String whereString = ' 1=1 ';
    List whereList = [];

    if (nameLike != null && nameLike.isNotEmpty) {
      whereString = '${SpecialtyFieldSqlite.name.key} LIKE ?';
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

    return List.generate(result.length, (i) => SpecialtyDto.fromMap(result[i]));
  }

  Future<SpecialtyDto> getSpecialty(int specialtyId) async {
    final map = await (await db).query(
      tableName,
      where: '${SoftDeleteSqlMixin.onWhereNotDeleted()} AND ${SpecialtyFieldSqlite.id.key} = ?',
      whereArgs: [specialtyId],
    );

    if (map.isEmpty) {
      throw StateError('Specialty with id=$specialtyId not found or soft-deleted');
    }

    return SpecialtyDto.fromMap(map.last);
  }

  Future<int> updateSpecialty(SpecialtyDto specialty) async {
    await (await db).update(
      tableName,
      specialty.toMap(),
      where: '${SpecialtyFieldSqlite.id.key} = ?',
      whereArgs: [specialty.id],
    );

    _internalRefresh();
    return specialty.id;
  }

  Future<void> softDeleteSpecialty(int specialtyId) async {
    await (await db).update(
      tableName,
      {SoftDeleteSqlMixin.columnDeletedAt: DateTime.now().millisecondsSinceEpoch},
      where: '${SpecialtyFieldSqlite.id.key} = ?',
      whereArgs: [specialtyId],
    );
    _internalRefresh();
  }

  Future<void> restoreSpecialty(int specialtyId) async {
    await (await db).update(
      tableName,
      {SoftDeleteSqlMixin.columnDeletedAt: null},
      where: '${SpecialtyFieldSqlite.id.key} = ?',
      whereArgs: [specialtyId],
    );
    _internalRefresh();
  }

  Future<void> deleteSpecialty(int specialtyId) async {
    await (await db).delete(
      tableName,
      where: '${SpecialtyFieldSqlite.id.key} = ?',
      whereArgs: [specialtyId],
    );
    _internalRefresh();
  }

  void dispose() {
    _streamController.close();
    dispose();
  }
}
