import 'package:work_schedule/data/models/employee.dart';
import 'package:work_schedule/data/providers/sqflite/employee_dao.dart';
import 'package:work_schedule/data/repository/mixins/foreign_repository.dart';

class EmployeeRepository with ForeignRepository {
  static const columnId = 'id';
  static const columnName = 'name';
  static const columnSpecialtyId = 'specialty_id';

  @override
  String get joinAlias => 'employee';

  @override
  String get foreignKeyColumnName => columnSpecialtyId;

  final employeeDao = EmployeeDao();

  Future getAllEmployees({String? nameLike}) => employeeDao.fetchEmployeesWithSpecialties(nameLike: nameLike);

  Future getEmployee(int employeeId) => employeeDao.getEmployee(employeeId);

  Future getEmployeeWithSpecialty(int employeeId) => employeeDao.getEmployeeWithSpecialty(employeeId);

  Future createEmployee(Employee employee) => employeeDao.insertEmployee(employee);

  Future updateEmployee(Employee employee) => employeeDao.updateEmployee(employee);

  Future softDeleteEmployee(int employeeId) => employeeDao.softDeleteEmployee(employeeId);

  Future deleteEmployee(int employeeId) => employeeDao.deleteEmployee(employeeId);
}
