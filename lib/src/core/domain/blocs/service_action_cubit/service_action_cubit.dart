import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:work_schedule/src/core/domain/repositories/service_repository.dart';

part 'service_action_state.dart';

class ServiceActionCubit extends Cubit<ServiceActionState> {
  final ServiceRepository _serviceRepository;

  ServiceActionCubit(this._serviceRepository) : super(ServiceActionInitial());

  Future<void> softDeleteService(int serviceId) async {
    try {
      emit(ServiceActionInProgress());
      await _serviceRepository.softDeleteService(serviceId);
      emit(ServiceDeleteSuccess(serviceId));
    } catch (e) {
      emit(ServiceDeleteFailure(serviceId, e.toString()));
    }
  }

  Future<void> restoreService(int serviceId) async {
    try {
      emit(ServiceActionInProgress());
      await _serviceRepository.softRestoreService(serviceId);
      emit(ServiceRestoreSuccess(serviceId));
    } catch (e) {
      emit(ServiceRestoreFailure(serviceId, e.toString()));
    }
  }
}
