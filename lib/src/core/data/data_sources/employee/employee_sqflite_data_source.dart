import 'package:work_schedule/src/core/data/data_sources/employee/employee_data_source.dart';
import 'package:work_schedule/src/core/data/dtos/employee_dto.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/employee_dao.dart';

class EmployeeSqfliteDataSource implements EmployeeDataSource {
  final EmployeeDao _employeeDao;

  EmployeeSqfliteDataSource(this._employeeDao);

  @override
  Stream<List<EmployeeDto>> getStreamOfEmployees(String? name) {
    return _employeeDao.getStreamOfEmployees(name: name);
  }

  @override
  Future<List<EmployeeDto>> getAllEmployees(
    String? nameLike, {
    bool withDeleted = false,
    bool withSpecialty = false,
  }) async {
    if (withSpecialty) {
      return await _employeeDao.fetchEmployeesWithSpecialties(nameLike: nameLike, withDeleted: withDeleted);
    } else {
      return await _employeeDao.getEmployees(nameLike: nameLike, withDeleted: withDeleted);
    }
  }

  @override
  Future<EmployeeDto> getEmployee(int employeeId, {bool withSpecialty = false}) async {
    if (withSpecialty) {
      return await _employeeDao.getEmployeeWithSpecialty(employeeId);
    } else {
      return await _employeeDao.getEmployee(employeeId);
    }
  }

  @override
  Future<int> createEmployee(EmployeeDto employee) async {
    return await _employeeDao.insertEmployee(employee);
  }

  @override
  Future<EmployeeDto> updateEmployee(EmployeeDto employee) async {
    return await _employeeDao.updateEmployee(employee);
  }

  @override
  Future<void> softDeleteEmployee(int employeeId) async {
    await _employeeDao.softDeleteEmployee(employeeId);
  }

  @override
  Future<void> softRestoreEmployee(int employeeId) async {
    await _employeeDao.restoreEmployee(employeeId);
  }

  @override
  Future<void> deleteEmployee(int employeeId) async {
    await _employeeDao.deleteEmployee(employeeId);
  }
}
