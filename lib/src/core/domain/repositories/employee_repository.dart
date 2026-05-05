import 'package:work_schedule/src/core/domain/entities/employee.dart';

abstract class EmployeeRepository {
  Future<List<Employee>> getAllEmployees({String? nameLike, bool withDeleted = false, bool withSpecialty = false});

  Future<Employee> getEmployee(int employeeId, {bool withSpecialty = false});

  Future<int> createEmployee(Employee employee);

  Future<Employee> updateEmployee(Employee employee);

  Future<void> softDeleteEmployee(int employeeId);

  Future<void> softRestoreEmployee(int employeeId);

  Future<void> deleteEmployee(int employeeId);
}
