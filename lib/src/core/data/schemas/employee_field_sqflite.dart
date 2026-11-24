import 'package:work_schedule/src/core/data/schemas/employee_field.dart';

enum EmployeeFieldSqflite {
  id(EmployeeField.id, 'id'),
  name(EmployeeField.name, 'name'),
  deletedAt(EmployeeField.deletedAt, 'deleted_at'),
  specialtyId(EmployeeField.specialtyId, 'specialty_id');

  final EmployeeField base;
  final String key;
  static const alias = 'employee';

  const EmployeeFieldSqflite(this.base, this.key);

  String get withAlias => '$alias.$key';
}
