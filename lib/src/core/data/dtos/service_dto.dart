import 'package:work_schedule/src/core/data/data_sources/mixins/deleted_at_decoders.dart';
import 'package:work_schedule/src/core/data/dtos/dtos.dart';
import 'package:work_schedule/src/core/data/schemas/service_field_sqflite.dart';

class ServiceDto extends Dtos {
  final int id;
  final String name;
  final int duration;
  final int? deletedAt;

  ServiceDto({required this.id, required this.name, required this.duration, this.deletedAt});

  factory ServiceDto.fromMap(Map<String, dynamic> map) {
    return ServiceDto(
      id: (map[ServiceFieldSqflite.id.key] as num).toInt(),
      name: map[ServiceFieldSqflite.name.key] as String,
      duration: (map[ServiceFieldSqflite.duration.key] as num).toInt(),
      deletedAt: parseDeletedAt(map[ServiceFieldSqflite.deletedAt.key])?.millisecondsSinceEpoch,
    );
  }

  @override
  Map<String, dynamic> toMap() {
    Map<String, dynamic> map = {
      ServiceFieldSqflite.name.key: name,
      ServiceFieldSqflite.duration.key: duration,
      ServiceFieldSqflite.deletedAt.key: deletedAt,
    };

    if (id > 0) {
      map[ServiceFieldSqflite.id.key] = id;
    }

    return map;
  }
}
