import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:work_schedule/src/core/domain/entities/employee.dart';
import 'package:work_schedule/src/core/domain/repositories/employee_repository.dart';

part 'employee_details_state.dart';

class EmployeeDetailsCubit extends Cubit<EmployeeDetailsState> {
  final EmployeeRepository _repository;

  EmployeeDetailsCubit(this._repository) : super(EmployeeDetailsInitial());

  Future<void> load(int id) async {
    emit(EmployeeDetailsLoading());

    try {
      final employee = await _repository.getEmployee(id, withSpecialty: true);
      emit(EmployeeDetailsLoaded(employee: employee));
    } catch (e) {
      emit(EmployeeDetailsError(e.toString()));
    }
  }
}
