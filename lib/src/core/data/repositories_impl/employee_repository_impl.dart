import 'package:work_schedule/src/core/data/data_sources/employee/employee_data_source.dart';
import 'package:work_schedule/src/core/data/mappers/employee_mapper.dart';
import 'package:work_schedule/src/core/domain/entities/employee.dart';
import 'package:work_schedule/src/core/domain/repositories/employee_repository.dart';

class EmployeeRepositoryImpl implements EmployeeRepository {
  final EmployeeDataSource _ds;
  final EmployeeMapper _mapper;

  EmployeeRepositoryImpl(this._ds, this._mapper);

  @override
  Future<List<Employee>> getAllEmployees({
    String? nameLike,
    bool withDeleted = false,
    bool withSpecialty = false,
  }) async {
    return _mapper
        .toEntityList(await _ds.getAllEmployees(nameLike, withDeleted: withDeleted, withSpecialty: withSpecialty));
  }

  @override
  Future<Employee> getEmployee(int employeeId, {bool withSpecialty = false}) async {
    return _mapper.toEntity(await _ds.getEmployee(employeeId, withSpecialty: withSpecialty));
  }

  @override
  Future<int> createEmployee(Employee employee) async {
    return await _ds.createEmployee(_mapper.toDto(employee));
  }

  @override
  Future<Employee> updateEmployee(Employee employee) async {
    return _mapper.toEntity(await _ds.updateEmployee(_mapper.toDto(employee)));
  }

  @override
  Future<void> softDeleteEmployee(int employeeId) async {
    await _ds.softDeleteEmployee(employeeId);
  }

  @override
  Future<void> softRestoreEmployee(int employeeId) async {
    await _ds.softRestoreEmployee(employeeId);
  }

  @override
  Future<void> deleteEmployee(int employeeId) async {
    await _ds.deleteEmployee(employeeId);
  }
}
