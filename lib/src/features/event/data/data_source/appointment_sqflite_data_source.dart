import 'package:sqflite/sqflite.dart';

import 'package:work_schedule/src/core/data/providers/sqflite/abstract_sqflite_provider.dart';
import 'package:work_schedule/src/features/event/data/data_source/appointment_data_source.dart';
import 'package:work_schedule/src/features/event/data/dtos/appointment_dto.dart';
import 'package:work_schedule/src/features/event/data/schemas/appointment_field_sqflite.dart';
import 'package:work_schedule/src/features/event/data/schemas/appointment_schema.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment_status.dart';

class AppointmentSqfliteDataSource implements AppointmentDataSource {
  final AbstractSqfliteProvider _sqlite;

  AppointmentSqfliteDataSource(this._sqlite);

  Future<Database> get _db => _sqlite.database;

  @override
  Future<List<AppointmentDto>> fetchInRange({
    required int fromMs,
    required int toMs,
    int? employeeId,
    int? clientId,
    int? roomId,
    bool includeCancelled = false,
    bool withDeleted = false,
  }) async {
    final where = <String>[
      '${AppointmentFieldSqflite.startMs.key} < ?',
      '${AppointmentFieldSqflite.endMs.key} > ?',
      if (employeeId != null) '${AppointmentFieldSqflite.employeeId.key} = ?',
      if (clientId != null) '${AppointmentFieldSqflite.clientId.key} = ?',
      if (roomId != null) '${AppointmentFieldSqflite.roomId.key} = ?',
      if (!includeCancelled) '${AppointmentFieldSqflite.status.key} <> ?',
      if (!withDeleted) '${AppointmentFieldSqflite.deletedAt.key} IS NULL',
    ];
    final args = <Object?>[
      toMs,
      fromMs,
      ?employeeId,
      ?clientId,
      ?roomId,
      if (!includeCancelled) AppointmentStatus.cancelled.name,
    ];

    final rows = await (await _db).query(
      AppointmentSchema.tableName,
      where: where.join(' AND '),
      whereArgs: args,
      orderBy: AppointmentFieldSqflite.startMs.key,
    );

    return rows.map(AppointmentDto.fromMap).toList();
  }

  @override
  Future<AppointmentDto> fetchById(int id) async {
    final list = await (await _db).query(
      AppointmentSchema.tableName,
      where: '${AppointmentFieldSqflite.id.key} = ?',
      whereArgs: [id],
    );

    if (list.isEmpty) {
      throw StateError('Appointment with id=$id not found');
    }

    return AppointmentDto.fromMap(list.first);
  }

  @override
  Future<int> insert(AppointmentDto dto) async =>
      await (await _db).insert(AppointmentSchema.tableName, dto.toMap()..remove(AppointmentFieldSqflite.id.key));

  @override
  Future<void> update(AppointmentDto dto) async => await (await _db).update(
    AppointmentSchema.tableName,
    dto.toMap()
      ..remove(AppointmentFieldSqflite.id.key)
      ..remove(AppointmentFieldSqflite.deletedAt.key),
    where: '${AppointmentFieldSqflite.id.key} = ?',
    whereArgs: [dto.id],
  );

  @override
  Future<void> softDelete(int id) => _setDeletedAt(id, DateTime.now().millisecondsSinceEpoch);

  @override
  Future<void> restore(int id) => _setDeletedAt(id, null);

  Future<void> _setDeletedAt(int id, int? value) async {
    await (await _db).update(
      AppointmentSchema.tableName,
      {AppointmentFieldSqflite.deletedAt.key: value},
      where: '${AppointmentFieldSqflite.id.key} = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<void> delete(int id) async {
    await (await _db).delete(
      AppointmentSchema.tableName,
      where: '${AppointmentFieldSqflite.id.key} = ?',
      whereArgs: [id],
    );
  }
}
