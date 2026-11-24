import 'package:work_schedule/src/core/data/schemas/specialty_field.dart';

enum SpecialtyFieldSqflite {
  id(SpecialtyField.id, 'id'),
  name(SpecialtyField.name, 'name'),
  deletedAt(SpecialtyField.deletedAt, 'deleted_at');

  final SpecialtyField base;
  final String key;
  static const alias = 'specialty';

  const SpecialtyFieldSqflite(this.base, this.key);

  String get withAlias => '$alias.$key';
}
