import 'package:work_schedule/src/core/data/dtos/employee_dto.dart';

abstract class EmployeeDataSource {
  Stream<List<EmployeeDto>> getStreamOfEmployees(String? name);

  Future<List<EmployeeDto>> getAllEmployees(String? nameLike, {bool withDeleted, bool withSpecialty});

  Future<EmployeeDto> getEmployee(int employeeId, {bool withSpecialty});

  Future<int> createEmployee(EmployeeDto employee);

  Future<EmployeeDto> updateEmployee(EmployeeDto employee);

  Future<void> softDeleteEmployee(int employeeId);

  Future<void> softRestoreEmployee(int employeeId);

  Future<void> deleteEmployee(int employeeId);
}
