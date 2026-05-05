part of 'employee_details_cubit.dart';

sealed class EmployeeDetailsState extends Equatable {
  const EmployeeDetailsState();
}

final class EmployeeDetailsInitial extends EmployeeDetailsState {
  @override
  List<Object> get props => [];
}

final class EmployeeDetailsLoading extends EmployeeDetailsState {
  @override
  List<Object> get props => [];
}

final class EmployeeDetailsLoaded extends EmployeeDetailsState {
  final Employee employee;

  const EmployeeDetailsLoaded({required this.employee});

  @override
  List<Object> get props => [employee];
}

class EmployeeDetailsError extends EmployeeDetailsState {
  final String message;

  const EmployeeDetailsError(this.message);

  @override
  List<Object?> get props => [message];
}
