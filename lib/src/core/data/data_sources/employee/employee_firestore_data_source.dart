import 'package:work_schedule/src/core/data/data_sources/employee/employee_data_source.dart';
import 'package:work_schedule/src/core/data/dtos/employee_dto.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/employee_cfs_collection.dart';

class EmployeeFirestoreDataSource implements EmployeeDataSource {
  final EmployeeCfsCollection _collection;

  EmployeeFirestoreDataSource(this._collection);

  @override
  Stream<List<EmployeeDto>> getStreamOfEmployees(String? name) {
    return _collection.getStreamOfEmployees(name: name);
  }

  @override
  Future<List<EmployeeDto>> getAllEmployees(
    String? nameLike, {
    bool withDeleted = false,
    bool withSpecialty = false,
  }) async {
    return await _collection.getEmployees(name: nameLike, withDeleted: withDeleted);
  }

  @override
  Future<EmployeeDto> getEmployee(int employeeId, {bool withSpecialty = false}) async {
    return await _collection.getEmployee(employeeId);
  }

  @override
  Future<int> createEmployee(EmployeeDto employee) async {
    return await _collection.insertEmployee(employee);
  }

  @override
  Future<EmployeeDto> updateEmployee(EmployeeDto employee) async {
    return await _collection.updateEmployee(employee);
  }

  @override
  Future<void> softDeleteEmployee(int employeeId) async {
    return await _collection.softDeleteEmployee(employeeId);
  }

  @override
  Future<void> softRestoreEmployee(int employeeId) async {
    return await _collection.restoreEmployee(employeeId);
  }

  @override
  Future<void> deleteEmployee(int employeeId) async {
    return await _collection.deleteEmployee(employeeId);
  }
}
