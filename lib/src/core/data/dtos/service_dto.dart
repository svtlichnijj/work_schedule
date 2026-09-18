import 'package:work_schedule/src/core/data/data_sources/mixins/deleted_at_decoders.dart';
import 'package:work_schedule/src/core/data/dtos/dtos.dart';
import 'package:work_schedule/src/core/data/schemas/service_field_sqlite.dart';

class ServiceDto extends Dtos {
  final int id;
  final String name;
  final int duration;
  final int? deletedAt;

  ServiceDto({required this.id, required this.name, required this.duration, this.deletedAt});

  factory ServiceDto.fromMap(Map<String, dynamic> map) {
    return ServiceDto(
      id: (map[ServiceFieldSqlite.id.key] as num).toInt(),
      name: map[ServiceFieldSqlite.name.key] as String,
      duration: (map[ServiceFieldSqlite.duration.key] as num).toInt(),
      deletedAt: parseDeletedAt(map[ServiceFieldSqlite.deletedAt.key])?.millisecondsSinceEpoch,
    );
  }

  @override
  Map<String, dynamic> toMap() {
    Map<String, dynamic> map = {
      ServiceFieldSqlite.name.key: name,
      ServiceFieldSqlite.duration.key: duration,
      ServiceFieldSqlite.deletedAt.key: deletedAt,
    };

    if (id > 0) {
      map[ServiceFieldSqlite.id.key] = id;
    }

    return map;
  }
}
