import 'package:work_schedule/src/core/data/schemas/specialty_field.dart';

enum SpecialtyFieldFirebase {
  id(SpecialtyField.id, 'id'),
  name(SpecialtyField.name, 'name'),
  deletedAt(SpecialtyField.deletedAt, 'deleted_at');

  final SpecialtyField base;
  final String key;
  static const alias = 'specialty';

  const SpecialtyFieldFirebase(this.base, this.key);

  String get withAlias => '$alias.$key';
}
