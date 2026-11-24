import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:work_schedule/src/core/domain/entities/employee.dart';
import 'package:work_schedule/src/core/domain/entities/specialty.dart';
import 'package:work_schedule/src/core/domain/repositories/employee_repository.dart';
import 'package:work_schedule/src/core/domain/repositories/specialty_repository.dart';

part 'employee_change_state.dart';

class EmployeeChangeCubit extends Cubit<EmployeeChangeState> {
  final EmployeeRepository _employeeRepository;
  final SpecialtyRepository _specialtyRepository;
  late final List<Specialty> _specialties;

  EmployeeChangeCubit({
    required Employee initialEmployee,
    required EmployeeRepository employeeRepository,
    required SpecialtyRepository specialtyRepository,
  }) : _employeeRepository = employeeRepository,
       _specialtyRepository = specialtyRepository,
       super(EmployeeChangeState(employee: initialEmployee, isAddingEmployee: initialEmployee.isEmpty)) {
    _fillSpecialties();
  }

  List<Specialty> get specialties => _specialties;

  Future<void> _fillSpecialties() async {
    try {
      emit(state.copyWith(status: EmployeeFormStatus.loading, message: 'Processing Data...'));
      _specialties = await _specialtyRepository.getAllSpecialties();

      if (!state.isAddingEmployee && state.employee.specialty.isDeleted) {
        _specialties.insert(0, state.employee.specialty);
      }

      emit(state.copyWith(status: EmployeeFormStatus.initial, message: ''));
    } catch (e) {
      emit(
        state.copyWith(
          status: EmployeeFormStatus.failure,
          message: 'Can\'t load specialties for Employee!\n\n${e.toString()}',
        ),
      );
    }
  }

  void nameChanged(String name) {
    final nameError = _validateName(name);
    emit(
      state.copyWith(
        employee: state.employee.copyWith(name: name),
        status: EmployeeFormStatus.initial,
        message: '',
        nameError: nameError,
      ),
    );
  }

  void specialtyChanged(int? specialtyId) {
    String undefinedSpecialtyMessage = '';
    final newSpecialty = _specialties.firstWhere(
      (specialty) => specialty.id == specialtyId,
      orElse: () {
        undefinedSpecialtyMessage = 'Could not found Specialty by ID "$specialtyId"';
        return Specialty.empty();
      },
    );

    if (undefinedSpecialtyMessage.isNotEmpty) {
      emit(state.copyWith(status: EmployeeFormStatus.failure, message: '', specialtyError: undefinedSpecialtyMessage));
      return;
    }

    final specialtyError = _validateSpecialty(newSpecialty);
    emit(
      state.copyWith(
        employee: state.employee.copyWith(specialty: newSpecialty),
        status: EmployeeFormStatus.initial,
        message: '',
        specialtyError: specialtyError,
      ),
    );
  }

  Future<void> submitEmployee() async {
    final nameError = _validateName(state.employee.name);
    final specialtyError = _validateSpecialty(state.employee.specialty);

    if (nameError != null || specialtyError != null) {
      emit(
        state.copyWith(
          status: EmployeeFormStatus.failure,
          message: 'Please correct the errors',
          nameError: nameError,
          specialtyError: specialtyError,
        ),
      );
      return;
    }

    emit(state.copyWith(status: EmployeeFormStatus.submitting));
    try {
      if (state.isAddingEmployee) {
        await _createEmployee();
      } else {
        await _updateEmployee();
      }
    } catch (e) {
      emit(state.copyWith(status: EmployeeFormStatus.failure, message: e.toString()));
    }
  }

  Future<void> _createEmployee() async {
    try {
      int employeeId = await _employeeRepository.createEmployee(state.employee);
      emit(
        state.copyWith(
          employee: state.employee.copyWith(id: employeeId),
          status: EmployeeFormStatus.success,
          message: 'Created Employee #$employeeId',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: EmployeeFormStatus.failure,
          message: 'Can\'t create employee ${state.employee.toString()}!\n\n${e.toString()}',
        ),
      );
    }
  }

  Future<void> _updateEmployee() async {
    try {
      Employee employee = await _employeeRepository.updateEmployee(state.employee);
      emit(
        state.copyWith(
          employee: state.employee.copyWith(id: employee.id),
          status: EmployeeFormStatus.success,
          message: 'Updated Employee #$employee',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: EmployeeFormStatus.failure,
          message: 'Can\'t update employee ${state.employee.toString()}!\n\n${e.toString()}',
        ),
      );
    }
  }

  String? _validateName(String employeeName) {
    if (employeeName.isEmpty) {
      return 'Please enter Name';
    } else if (employeeName.contains('!')) {
      return 'Please remove "!" from Name';
    }

    return null;
  }

  String? _validateSpecialty(Specialty specialty) {
    if (specialty.id == null || (specialty.id.runtimeType is! int && specialty.id! <= 0)) {
      return 'Please choice Specialty';
    }

    if (specialty.isDeleted) {
      return 'The selected Specialty has been removed';
    }

    if (!_specialties.contains(specialty)) {
      return 'Please choice correct Specialty';
    }

    return null;
  }
}
