part of 'employees_list_bloc.dart';

@freezed
class EmployeesListEvent with _$EmployeesListEvent {
  const factory EmployeesListEvent.started() = _Started;

  const factory EmployeesListEvent.refreshed({String? nameLike}) = _Refreshed;

  const factory EmployeesListEvent.toggleIncludeDeleted() = _ToggleIncludeDeleted;

  const factory EmployeesListEvent.softDeleted({required int employeeId}) = _SoftDeleted;

  const factory EmployeesListEvent.restored({required int employeeId}) = _Restored;
}
