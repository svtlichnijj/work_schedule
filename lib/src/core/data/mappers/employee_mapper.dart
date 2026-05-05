import 'package:work_schedule/src/core/data/dtos/employee_dto.dart';
import 'package:work_schedule/src/core/data/mappers/specialty_mapper.dart';
import 'package:work_schedule/src/core/domain/entities/employee.dart';

abstract class EmployeeMapper {
  SpecialtyMapper get specialtyMapper;

  Employee toEntity(EmployeeDto e);

  List<Employee> toEntityList(List<EmployeeDto> e);

  EmployeeDto toDto(Employee e);
}
