import 'package:work_schedule/src/core/data/schemas/service_field.dart';

enum ServiceFieldFirebase {
  id(ServiceField.id, 'id'),
  name(ServiceField.name, 'name'),
  duration(ServiceField.duration, 'duration'),
  deletedAt(ServiceField.deletedAt, 'deleted_at');

  final ServiceField base;
  final String key;
  static const alias = 'service';

  const ServiceFieldFirebase(this.base, this.key);

  String get withAlias => '$alias.$key';
}
