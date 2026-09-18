import 'package:work_schedule/src/core/data/data_sources/mixins/deleted_at_decoders.dart';
import 'package:work_schedule/src/core/data/dtos/dtos.dart';
import 'package:work_schedule/src/core/data/schemas/specialty_field_sqlite.dart';

class SpecialtyDto extends Dtos {
  final int id;
  final String name;
  final int? deletedAt;

  SpecialtyDto({required this.id, required this.name, this.deletedAt});

  factory SpecialtyDto.fromMap(Map<String, dynamic> map) {
    return SpecialtyDto(
      id: (map[SpecialtyFieldSqlite.id.key] as num).toInt(),
      name: map[SpecialtyFieldSqlite.name.key] as String,
      deletedAt: parseDeletedAt(map[SpecialtyFieldSqlite.deletedAt.key])?.millisecondsSinceEpoch,
    );
  }

  factory SpecialtyDto.fromMapWithAlias(Map<String, dynamic> map) {
    return SpecialtyDto(
      id: (map[SpecialtyFieldSqlite.id.withAlias] as num).toInt(),
      name: map[SpecialtyFieldSqlite.name.withAlias] as String,
      deletedAt: parseDeletedAt(map[SpecialtyFieldSqlite.deletedAt.withAlias])?.millisecondsSinceEpoch,
    );
  }

  @override
  Map<String, dynamic> toMap() {
    Map<String, dynamic> map = {
      SpecialtyFieldSqlite.name.key: name,
      SpecialtyFieldSqlite.deletedAt.key: deletedAt,
    };

    if (id > 0) {
      map[SpecialtyFieldSqlite.id.key] = id;
    }

    return map;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SpecialtyDto && id == other.id && name == other.name && deletedAt == other.deletedAt;

  @override
  int get hashCode => Object.hash(id, name, deletedAt);
}
