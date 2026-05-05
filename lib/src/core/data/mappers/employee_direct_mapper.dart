import 'package:work_schedule/src/core/data/dtos/dtos.dart';
import 'package:work_schedule/src/core/data/dtos/employee_dto.dart';
import 'package:work_schedule/src/core/data/mappers/employee_mapper.dart';
import 'package:work_schedule/src/core/data/mappers/specialty_direct_mapper.dart';
import 'package:work_schedule/src/core/data/mappers/specialty_mapper.dart';
import 'package:work_schedule/src/core/domain/entities/employee.dart';
import 'package:work_schedule/src/core/domain/entities/specialty.dart';

class EmployeeDirectMapper implements EmployeeMapper {
  @override
  final SpecialtyMapper specialtyMapper = SpecialtyDirectMapper();

  @override
  Employee toEntity(EmployeeDto e) => Employee(
        id: e.id <= 0 ? null : e.id,
        name: e.name,
        deletedAt: e.deletedAt != null ? DateTime.fromMillisecondsSinceEpoch(e.deletedAt as int) : null,
        specialty: e.specialty != null ? specialtyMapper.toEntity(e.specialty!) : Specialty.empty(),
      );

  @override
  List<Employee> toEntityList(List<EmployeeDto> employees) =>
      List.generate(employees.length, (i) => toEntity(employees[i]));

  @override
  EmployeeDto toDto(Employee e) => EmployeeDto(
        id: e.id ?? Dtos.idForCreating,
        name: e.name,
        deletedAt: e.deletedAt?.millisecondsSinceEpoch,
        specialtyId: e.specialty.id ?? Dtos.idForCreating,
        specialty: specialtyMapper.toDto(e.specialty),
      );
}
