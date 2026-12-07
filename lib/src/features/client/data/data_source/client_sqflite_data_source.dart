import 'dart:convert';

import 'package:meta/meta.dart';
import 'package:sqflite/sqflite.dart';

import 'package:work_schedule/src/core/data/providers/sqflite/abstract_sqflite_provider.dart';
import 'package:work_schedule/src/features/client/data/data_source/client_data_source.dart';
import 'package:work_schedule/src/features/client/data/dtos/client_contact_dto.dart';
import 'package:work_schedule/src/features/client/data/dtos/client_dto.dart';
import 'package:work_schedule/src/features/client/data/schemas/client_contact_field_sqflite.dart';
import 'package:work_schedule/src/features/client/data/schemas/client_contact_schema.dart';
import 'package:work_schedule/src/features/client/data/schemas/client_field_sqflite.dart';
import 'package:work_schedule/src/features/client/data/schemas/client_schema.dart';

class ClientSqfliteDataSource implements ClientDataSource {
  final AbstractSqfliteProvider _sqlite;
  bool? _jsonSupported;

  ClientSqfliteDataSource(this._sqlite, {@visibleForTesting bool? jsonSupported}) : _jsonSupported = jsonSupported;

  Future<Database> get _db => _sqlite.database;

  Future<bool> _hasJson(Database db) async {
    final cached = _jsonSupported;
    if (cached != null) return cached;
    try {
      await db.rawQuery('SELECT json_group_array(1)');
      return _jsonSupported = true;
    } catch (_) {
      return _jsonSupported = false;
    }
  }

  @override
  Future<List<ClientDto>> fetchAll({
    bool onlyActive = true,
    bool withDeleted = false,
    bool withContacts = false,
  }) async {
    if (!withContacts) {
      final maps = await (await _db).query(
        ClientSchema.tableName,
        where: _buildWhere(onlyActive: onlyActive, withDeleted: withDeleted),
        orderBy: '${ClientFieldSqflite.name.key}, ${ClientFieldSqflite.surname.key}',
      );

      return maps.map(ClientDto.fromMap).toList();
    }

    final list = await _loadWithContacts(
      await _db,
      where: _buildWhere(onlyActive: onlyActive, withDeleted: withDeleted, aliased: true),
    );

    return list.map(ClientDto.fromMapWithContacts).toList();
  }

  @override
  Future<ClientDto> fetchById(int id, {bool withContacts = false}) async {
    if (!withContacts) {
      final maps = await (await _db).query(
        ClientSchema.tableName,
        where: '${ClientFieldSqflite.id.key} = ?',
        whereArgs: [id],
        limit: 1,
      );

      if (maps.isEmpty) {
        throw StateError('Client with id=$id not found');
      }

      return ClientDto.fromMap(maps.first);
    }

    final list = await _loadWithContacts(await _db, where: '${ClientFieldSqflite.id.withAlias} = ?', args: [id]);

    if (list.isEmpty) {
      throw StateError('Client with id=$id not found');
    }

    return ClientDto.fromMapWithContacts(list.first);
  }

  String? _buildWhere({required bool onlyActive, required bool withDeleted, bool aliased = false}) {
    String col(ClientFieldSqflite f) => aliased ? f.withAlias : f.key;
    final conditions = [
      if (onlyActive) '${col(ClientFieldSqflite.isActive)} = 1',
      if (!withDeleted) '${col(ClientFieldSqflite.deletedAt)} IS NULL',
    ];

    return conditions.isEmpty ? null : conditions.join(' AND ');
  }

  Future<List<Map<String, Object?>>> _loadWithContacts(
    Database db, {
    String? where,
    List<Object?> args = const [],
  }) async {
    if (await _hasJson(db)) {
      final rows = await db.rawQuery(_sqlJson(where), args);
      return _decodeJsonContacts(rows);
    }

    final rows = await db.rawQuery(_sqlFlat(where), args);
    return _groupFlatContacts(rows);
  }

  String _sqlJson(String? where) {
    final clientColumns = [for (final f in ClientFieldSqflite.values) "${f.withAlias} AS '${f.withAlias}'"].join(', ');
    final type = ClientContactFieldSqflite.type;
    final value = ClientContactFieldSqflite.value;

    return '''
      SELECT $clientColumns,
        json_group_array(
          CASE WHEN ${ClientContactFieldSqflite.id.withAlias} IS NULL THEN NULL
               ELSE json_object('${type.key}', ${type.withAlias}, '${value.key}', ${value.withAlias})
          END
        ) AS '${ClientDto.contactsKey}'
      FROM ${ClientSchema.tableName} AS ${ClientFieldSqflite.alias}
      LEFT JOIN ${ClientContactSchema.tableName} AS ${ClientContactFieldSqflite.alias}
        ON ${ClientContactFieldSqflite.clientId.withAlias} = ${ClientFieldSqflite.id.withAlias}
      ${where == null ? '' : 'WHERE $where'}
      GROUP BY ${ClientFieldSqflite.id.withAlias}
      ORDER BY ${ClientFieldSqflite.name.withAlias}, ${ClientFieldSqflite.id.withAlias}
    ''';
  }

  List<Map<String, Object?>> _decodeJsonContacts(List<Map<String, Object?>> rows) => [
    for (final row in rows)
      {
        for (final f in ClientFieldSqflite.values) f.key: row[f.withAlias],
        ClientDto.contactsKey: [
          for (final item in jsonDecode(row[ClientDto.contactsKey] as String) as List)
            if (item is Map) Map<String, Object?>.from(item),
        ],
      },
  ];

  String _sqlFlat(String? where) {
    final columns = [
      for (final f in ClientFieldSqflite.values) "${f.withAlias} AS '${f.withAlias}'",
      for (final f in ClientContactFieldSqflite.values) "${f.withAlias} AS '${f.withAlias}'",
    ].join(', ');

    return '''
      SELECT $columns
      FROM ${ClientSchema.tableName} AS ${ClientFieldSqflite.alias}
      LEFT JOIN ${ClientContactSchema.tableName} AS ${ClientContactFieldSqflite.alias}
        ON ${ClientContactFieldSqflite.clientId.withAlias} = ${ClientFieldSqflite.id.withAlias}
      ${where == null ? '' : 'WHERE $where'}
      ORDER BY ${ClientFieldSqflite.name.withAlias},
               ${ClientFieldSqflite.id.withAlias},
               ${ClientContactFieldSqflite.id.withAlias}
    ''';
  }

  List<Map<String, Object?>> _groupFlatContacts(List<Map<String, Object?>> rows) {
    final clients = <int, Map<String, Object?>>{};

    for (final row in rows) {
      final clientId = (row[ClientFieldSqflite.id.withAlias] as num).toInt();

      final client = clients.putIfAbsent(
        clientId,
        () => {
          for (final f in ClientFieldSqflite.values) f.key: row[f.withAlias],
          ClientDto.contactsKey: <Map<String, Object?>>[],
        },
      );

      if (row[ClientContactFieldSqflite.id.withAlias] != null) {
        (client[ClientDto.contactsKey]! as List<Map<String, Object?>>).add({
          ClientContactFieldSqflite.type.key: row[ClientContactFieldSqflite.type.withAlias],
          ClientContactFieldSqflite.value.key: row[ClientContactFieldSqflite.value.withAlias],
        });
      }
    }

    return clients.values.toList();
  }

  @override
  Future<int> insert(ClientDto dto) async {
    return await (await _db).transaction<int>((txn) async {
      final id = await txn.insert(ClientSchema.tableName, dto.toMap()..remove(ClientFieldSqflite.id.key));

      final contacts = dto.contacts;
      if (contacts != null) {
        await _insertContacts(txn, id, contacts);
      }

      return id;
    });
  }

  @override
  Future<void> update(ClientDto dto) async {
    await (await _db).transaction((txn) async {
      await txn.update(
        ClientSchema.tableName,
        dto.toMap()
          ..remove(ClientFieldSqflite.id.key)
          ..remove(ClientFieldSqflite.deletedAt.key),
        where: '${ClientFieldSqflite.id.key} = ?',
        whereArgs: [dto.id],
      );

      final contacts = dto.contacts;
      if (contacts != null) {
        await txn.delete(
          ClientContactSchema.tableName,
          where: '${ClientContactFieldSqflite.clientId.key} = ?',
          whereArgs: [dto.id],
        );
        await _insertContacts(txn, dto.id, contacts);
      }
    });
  }

  @override
  Future<void> softDelete(int id) => _setDeletedAt(id, DateTime.now().millisecondsSinceEpoch);

  @override
  Future<void> restore(int id) => _setDeletedAt(id, null);

  @override
  Future<void> delete(int id) async {
    await (await _db).delete(ClientSchema.tableName, where: '${ClientFieldSqflite.id.key} = ?', whereArgs: [id]);
  }

  Future<void> _insertContacts(DatabaseExecutor txn, int clientId, List<ClientContactDto> contacts) async {
    if (contacts.isEmpty) return;
    final batch = txn.batch();
    for (final c in contacts) {
      batch.insert(ClientContactSchema.tableName, {...c.toMap(), ClientContactFieldSqflite.clientId.key: clientId});
    }
    await batch.commit(noResult: true);
  }

  Future<void> _setDeletedAt(int id, int? value) async {
    await (await _db).update(
      ClientSchema.tableName,
      {ClientFieldSqflite.deletedAt.key: value},
      where: '${ClientFieldSqflite.id.key} = ?',
      whereArgs: [id],
    );
  }
}
