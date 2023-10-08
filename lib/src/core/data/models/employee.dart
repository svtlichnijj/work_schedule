import 'package:work_schedule/src/core/data/models/model.dart';
import 'package:work_schedule/src/core/data/models/specialty.dart';
import 'package:work_schedule/src/core/data/repositories/employee_repository.dart';
import 'package:work_schedule/src/core/data/repositories/specialty_repository.dart';

class Employee extends Model {
  int _id = Model.idForCreating;

  @override
  int get id => _id;
  String name;
  int _specialtyId = Model.idForCreating;
  Specialty specialty;

  Employee({required this.name, required this.specialty}) {
    _specialtyId = specialty.id;
  }

  factory Employee.fromMap(Map<String, dynamic> map) {
    Employee employee = Employee(
      name: map[EmployeeRepository.columnName],
      specialty: Specialty.fromMap(map),
    );
    employee._id = map[EmployeeRepository.columnId];
    employee._specialtyId = map[EmployeeRepository.columnSpecialtyId];

    return employee;
  }

  factory Employee.fromMapWithSpecialty(Map<String, dynamic> map) {
    EmployeeRepository employeeRepository = EmployeeRepository();
    Employee employee = Employee(
        name: map['${employeeRepository.joinAlias}.${EmployeeRepository.columnName}'],
        specialty: Specialty.fromMapWithAlias(map));
    employee._id = map['${employeeRepository.joinAlias}.${EmployeeRepository.columnId}'];
    employee._specialtyId = map['${employeeRepository.joinAlias}.${EmployeeRepository.columnSpecialtyId}'];

    return employee;
  }

  factory Employee.fromNoSqlWithSpecialty(Map<String, dynamic> map) {
    Employee employee = Employee(
        name: map[EmployeeRepository.columnName], specialty: Specialty.fromMap(map[SpecialtyRepository().joinAlias]));
    employee._id = map[EmployeeRepository.columnId];
    employee._specialtyId = map[EmployeeRepository.columnSpecialtyId];

    return employee;
  }

  @override
  Map<String, dynamic> toMap() {
    Map<String, dynamic> map = {
      EmployeeRepository.columnName: name,
      EmployeeRepository.columnSpecialtyId: _specialtyId,
    };

    if (_id != Model.idForCreating) {
      map[EmployeeRepository.columnId] = _id;
    }

    return map;
  }

  Map<String, dynamic> toMapWithSpecialty() {
    EmployeeRepository employeeRepository = EmployeeRepository();
    SpecialtyRepository specialtyRepository = SpecialtyRepository();
    Map<String, dynamic> map = {
      '${employeeRepository.joinAlias}.${EmployeeRepository.columnName}': name,
      '${employeeRepository.joinAlias}.${EmployeeRepository.columnSpecialtyId}': _specialtyId,
      '${specialtyRepository.joinAlias}.${SpecialtyRepository.columnId}': specialty.id,
      '${specialtyRepository.joinAlias}.${SpecialtyRepository.columnName}': specialty.name,
    };

    if (_id != Model.idForCreating) {
      map['${employeeRepository.joinAlias}.${EmployeeRepository.columnId}'] = _id;
    }
    return map;
  }

  Map<String, dynamic> toNoSqlWithSpecialty() {
    Map<String, dynamic> map = {
      EmployeeRepository.columnName: name,
      EmployeeRepository.columnSpecialtyId: _specialtyId,
      SpecialtyRepository().joinAlias: {
        SpecialtyRepository.columnId: specialty.id,
        SpecialtyRepository.columnName: specialty.name,
      }
    };

    if (_id != Model.idForCreating) {
      map[EmployeeRepository.columnId] = _id;
    }

    return map;
  }

  bool isEqualsEmployees(Employee other) {
    return identical(this, other) ||
        runtimeType == other.runtimeType &&
            _id == other.id &&
            name == other.name &&
            specialty.isEqualsSpecialties(other.specialty);
  }

  void setSpecialtyId(int specialtyId) {
    Map<String, dynamic>? specialtyMap = specialty.toMap();
    specialtyMap[SpecialtyRepository.columnId] = specialtyId;
    specialty = Specialty.fromMap(specialtyMap);
    _specialtyId = specialtyId;
  }

  @override
  String toString() {
    return 'Employee{hashCode: $hashCode, id: $_id, name: $name, specialtyHashCode: ${specialty.hashCode}, '
        'specialty: ${specialty.name}, specialtyId: ${specialty.id}}';
  }
}
