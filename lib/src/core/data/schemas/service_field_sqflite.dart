import 'package:work_schedule/src/core/data/schemas/service_field.dart';

enum ServiceFieldSqflite {
  id(ServiceField.id, 'id'),
  name(ServiceField.name, 'name'),
  duration(ServiceField.duration, 'duration'),
  deletedAt(ServiceField.deletedAt, 'deleted_at');

  final ServiceField base;
  final String key;
  static const alias = 'service';

  const ServiceFieldSqflite(this.base, this.key);

  String get withAlias => '$alias.$key';
}
