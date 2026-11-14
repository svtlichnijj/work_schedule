import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:work_schedule/src/core/domain/blocs/common/bloc_transformer.dart';
import 'package:work_schedule/src/core/domain/entities/service.dart';
import 'package:work_schedule/src/core/domain/repositories/service_repository.dart';

part 'service_form_event.dart';
part 'service_form_state.dart';

class ServiceFormBloc extends Bloc<ServiceFormEvent, ServiceFormState> {
  final ServiceRepository _serviceRepository;

  ServiceFormBloc(this._serviceRepository, Service? initialService) : super(ServiceFormState.initial(initialService)) {
    on<ServiceNameChanged>(
      _onNameChanged,
      transformer: BlocTransformer.debounceRestartable(const Duration(milliseconds: 400)),
    );
    on<ServiceDurationChanged>(_onDurationChanged);
    on<ServiceFormSubmitted>(_onSubmitted);
  }

  Future<void> _onNameChanged(ServiceNameChanged event, Emitter<ServiceFormState> emit) async {
    emit(state.copyWith(status: ServiceFormStatus.validating));
    final error = await _validateNaming(event.serviceName);

    emit(
      state.copyWith(
        service: state.service.copyWith(name: event.serviceName),
        status: error == null ? ServiceFormStatus.editing : ServiceFormStatus.failure,
        errorText: error,
      ),
    );
  }

  void _onDurationChanged(ServiceDurationChanged event, Emitter<ServiceFormState> emit) {
    emit(state.copyWith(service: state.service.copyWith(duration: event.duration)));
  }

  Future<void> _onSubmitted(ServiceFormSubmitted event, Emitter<ServiceFormState> emit) async {
    if (state.errorText != null) return;

    emit(state.copyWith(status: ServiceFormStatus.submitting));

    try {
      if (state.isAddingService) {
        await _createService(emit);
      } else {
        await _updateService(emit);
      }
    } catch (e) {
      emit(state.copyWith(status: ServiceFormStatus.failure, message: 'Can\'t submit service!\n\n${e.toString()}'));
    }
  }

  Future<void> _createService(Emitter<ServiceFormState> emit) async {
    try {
      int serviceId = await _serviceRepository.createService(state.service);
      final newService = state.service.copyWith(id: serviceId);
      emit(
        state.copyWith(
          service: newService,
          status: ServiceFormStatus.success,
          message: 'Created service ${newService.toString()}',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ServiceFormStatus.failure,
          errorText: 'Can\'t create service: ${state.service.toString()}!\n\n${e.toString()}',
        ),
      );
    }
  }

  Future<void> _updateService(Emitter<ServiceFormState> emit) async {
    try {
      Service serviceOut = await _serviceRepository.updateService(state.service);
      emit(
        state.copyWith(
          service: serviceOut,
          status: ServiceFormStatus.success,
          message: 'Updated service ${serviceOut.toString()}',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ServiceFormStatus.failure,
          errorText: 'Can\'t update service: ${state.service.toString()}!\n\n${e.toString()}',
        ),
      );
    }
  }

  Future<String?> _validateNaming(String serviceName) async {
    if (serviceName.isEmpty) {
      return 'Please enter name of the service';
    } else if (serviceName.contains('!')) {
      return 'Please remove "!" from name of the service';
    }

    return null;
  }
}
