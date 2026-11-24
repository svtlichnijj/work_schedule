import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:work_schedule/src/core/domain/entities/specialty.dart';

part 'employee.freezed.dart';
part 'employee.g.dart';

@freezed
sealed class Employee with _$Employee {
  const factory Employee({
    int? id,
    required String name,
    @Default(null) DateTime? deletedAt,
    required Specialty specialty,
  }) = _Employee;

  const Employee._();

  factory Employee.fromJson(Map<String, dynamic> json) => _$EmployeeFromJson(json);

  factory Employee.empty() => Employee(name: '', specialty: Specialty.empty());

  bool get isEmpty => (id == null || id == 0 || id == -1) && name.isEmpty && specialty.isEmpty;

  bool get isNew => id == null || id == 0 || id == -1;

  bool get isDeleted => deletedAt != null;

  bool isEqualsEmployees(Employee other) => this == other;
}
