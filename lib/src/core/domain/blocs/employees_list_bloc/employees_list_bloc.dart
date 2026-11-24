import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:work_schedule/src/core/domain/entities/employee.dart';
import 'package:work_schedule/src/core/domain/repositories/employee_repository.dart';

part 'employees_list_bloc.freezed.dart';
part 'employees_list_event.dart';
part 'employees_list_state.dart';

class EmployeesListBloc extends Bloc<EmployeesListEvent, EmployeesListState> {
  final EmployeeRepository _employeeRepository;

  EmployeesListBloc(EmployeeRepository employeeRepository)
    : _employeeRepository = employeeRepository,
      super(const EmployeesListState.initial()) {
    on<_Started>(_onStarted);
    on<_Refreshed>(_onRefreshed);
    on<_ToggleIncludeDeleted>(_onToggleIncludeDeleted);
    on<_SoftDeleted>(_onSoftDeleted);
    on<_Restored>(_onRestored);

    add(const EmployeesListEvent.started());
  }

  Future<void> _onStarted(_Started event, Emitter<EmployeesListState> emit) async {
    await _getEmployees(emit, includeDeleted: state.includeDeleted);
  }

  Future<void> _onRefreshed(_Refreshed event, Emitter<EmployeesListState> emit) async {
    final currentNameLike = event.nameLike ?? state.nameLike;

    try {
      await _getEmployees(emit, includeDeleted: state.includeDeleted, nameLike: currentNameLike);
    } catch (e) {
      emit(
        EmployeesListState.failure(
          message: e.toString(),
          includeDeleted: state.includeDeleted,
          nameLike: currentNameLike,
        ),
      );
    }
  }

  Future<void> _onToggleIncludeDeleted(_ToggleIncludeDeleted event, Emitter<EmployeesListState> emit) async {
    final reverseIncludeDeleted = !state.includeDeleted;
    await _getEmployees(emit, includeDeleted: reverseIncludeDeleted, nameLike: state.nameLike);
  }

  Future<void> _onSoftDeleted(_SoftDeleted event, Emitter<EmployeesListState> emit) async {
    try {
      await _employeeRepository.softDeleteEmployee(event.employeeId);
      await _getEmployees(emit, includeDeleted: state.includeDeleted, nameLike: state.nameLike);
    } catch (e) {
      emit(
        EmployeesListState.failure(
          message: e.toString(),
          includeDeleted: state.includeDeleted,
          nameLike: state.nameLike,
        ),
      );
    }
  }

  Future<void> _onRestored(_Restored event, Emitter<EmployeesListState> emit) async {
    try {
      await _employeeRepository.softRestoreEmployee(event.employeeId);
      await _getEmployees(emit, includeDeleted: state.includeDeleted);
    } catch (e) {
      emit(
        EmployeesListState.failure(
          message: e.toString(),
          includeDeleted: state.includeDeleted,
          nameLike: state.nameLike,
        ),
      );
    }
  }

  Future<void> _getEmployees(Emitter<EmployeesListState> emit, {bool includeDeleted = false, String? nameLike}) async {
    try {
      emit(const EmployeesListState.loading());

      List<Employee> employees = await _employeeRepository.getAllEmployees(
        nameLike: nameLike,
        withDeleted: includeDeleted,
        withSpecialty: true,
      );

      emit(EmployeesListState.loaded(employees: employees, includeDeleted: includeDeleted, nameLike: nameLike));
    } catch (e) {
      emit(EmployeesListState.failure(message: e.toString(), includeDeleted: includeDeleted, nameLike: nameLike));
    }
  }
}
