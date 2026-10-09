import 'package:work_schedule/src/core/data/data_sources/mixins/deleted_at_decoders.dart';
import 'package:work_schedule/src/core/data/dtos/dtos.dart';
import 'package:work_schedule/src/core/data/dtos/specialty_dto.dart';
import 'package:work_schedule/src/core/data/schemas/employee_field_firebase.dart';
import 'package:work_schedule/src/core/data/schemas/employee_field_sqflite.dart';
import 'package:work_schedule/src/core/data/schemas/specialty_field_firebase.dart';

class EmployeeDto extends Dtos {
  final int id;
  final String name;
  final int specialtyId;
  final int? deletedAt;
  final SpecialtyDto? specialty;

  EmployeeDto({required this.id, required this.name, required this.specialtyId, this.deletedAt, this.specialty});

  factory EmployeeDto.fromMap(Map<String, dynamic> map) {
    return EmployeeDto(
      id: map[EmployeeFieldSqflite.id.key],
      name: map[EmployeeFieldSqflite.name.key],
      specialtyId: map[EmployeeFieldSqflite.specialtyId.key],
      deletedAt: parseDeletedAt(map[EmployeeFieldSqflite.deletedAt.key])?.millisecondsSinceEpoch,
      specialty: SpecialtyDto.fromMap(map),
    );
  }

  factory EmployeeDto.fromMapWithSpecialty(Map<String, dynamic> map) {
    return EmployeeDto(
      id: map[EmployeeFieldSqflite.id.withAlias],
      name: map[EmployeeFieldSqflite.name.withAlias],
      specialtyId: map[EmployeeFieldSqflite.specialtyId.withAlias],
      deletedAt: parseDeletedAt(map[EmployeeFieldSqflite.deletedAt.withAlias])?.millisecondsSinceEpoch,
      specialty: SpecialtyDto.fromMapWithAlias(map),
    );
  }

  factory EmployeeDto.fromNoSqlWithSpecialty(Map<String, dynamic> map) {
    return EmployeeDto(
      id: map[EmployeeFieldFirebase.id.key],
      name: map[EmployeeFieldFirebase.name.key],
      specialtyId: map[EmployeeFieldFirebase.specialtyId.key],
      deletedAt: map[EmployeeFieldFirebase.deletedAt.key],
      specialty: SpecialtyDto.fromMap(map),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    Map<String, dynamic> map = {
      EmployeeFieldSqflite.name.key: name,
      EmployeeFieldSqflite.specialtyId.key: specialtyId,
      EmployeeFieldSqflite.deletedAt.key: deletedAt,
    };

    if (id > 0) {
      map[EmployeeFieldSqflite.id.key] = id;
    }

    return map;
  }

  Map<String, dynamic> toNoSqlWithSpecialty() {
    Map<String, dynamic> map = {
      EmployeeFieldFirebase.name.key: name,
      EmployeeFieldFirebase.specialtyId.key: specialtyId,
      EmployeeFieldFirebase.deletedAt.key: deletedAt,
      SpecialtyFieldFirebase.alias: {
        SpecialtyFieldFirebase.id.key: specialty?.id,
        SpecialtyFieldFirebase.name.key: specialty?.name,
      },
    };

    if (!id.isNegative) {
      map[EmployeeFieldFirebase.id.key] = id;
    }

    return map;
  }

  @override
  String toString() {
    return 'Employee {'
        '{hashCode: $hashCode, id: $id, name: $name, specialtyId: $specialtyId, deletedAt: $deletedAt},'
        '{specialtyHashCode: ${specialty.hashCode}, specialty: ${specialty?.name}, specialtyId: ${specialty?.id}}, specialtyDeletedAt: ${specialty?.deletedAt}}'
        '}';
  }
}
