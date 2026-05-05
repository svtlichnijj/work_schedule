part of 'employee_change_cubit.dart';

enum EmployeeFormStatus { initial, loading, success, failure, submitting }

class EmployeeChangeState extends Equatable {
  final Employee employee;
  final bool isAddingEmployee;
  final EmployeeFormStatus status;
  final String message;
  final String? nameError;
  final String? specialtyError;

  const EmployeeChangeState({
    this.status = EmployeeFormStatus.initial,
    required this.employee,
    this.isAddingEmployee = true,
    this.message = '',
    this.nameError,
    this.specialtyError,
  });

  EmployeeChangeState copyWith({
    Employee? employee,
    bool? isAddingEmployee,
    EmployeeFormStatus? status,
    String? message,
    String? nameError,
    String? specialtyError,
  }) {
    return EmployeeChangeState(
      employee: employee ?? this.employee,
      isAddingEmployee: isAddingEmployee ?? this.isAddingEmployee,
      status: status ?? this.status,
      message: message ?? this.message,
      nameError: nameError,
      specialtyError: specialtyError,
    );
  }

  @override
  List<Object?> get props => [employee, isAddingEmployee, status, message, nameError, specialtyError];
}
