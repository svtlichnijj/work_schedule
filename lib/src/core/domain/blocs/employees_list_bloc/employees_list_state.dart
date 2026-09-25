part of 'employees_list_bloc.dart';

@freezed
sealed class EmployeesListState with _$EmployeesListState {
  const factory EmployeesListState.initial({
    @Default(false) bool includeDeleted,
    @Default(null) String? nameLike,
  }) = _Initial;

  const factory EmployeesListState.loading({
    @Default(false) bool includeDeleted,
    @Default(null) String? nameLike,
  }) = _Loading;

  const factory EmployeesListState.loaded({
    required List<Employee> employees,
    @Default(false) bool includeDeleted,
    @Default(null) String? nameLike,
  }) = _Loaded;

  const factory EmployeesListState.failure({
    required String message,
    @Default(false) bool includeDeleted,
    @Default(null) String? nameLike,
  }) = _Failure;
}
