import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work_schedule/src/core/data/models/service.dart';
import 'package:work_schedule/src/core/data/repositories/service_repository.dart';
import 'package:work_schedule/src/core/domain/blocs/common/bloc_transformer.dart';

part 'service_event.dart';
part 'service_state.dart';

class ServiceBloc extends Bloc<ServiceEvent, ServiceState> {
  static final _serviceRepository = ServiceRepository();

  static const Duration debounceUsernameDuration = Duration(milliseconds: 400);

  ServiceBloc() : super(ServiceInitial()) {
    on<ServiceCreated>(_createService);
    on<ServiceNameChanged>(
      _changeServiceName,
      transformer: BlocTransformer.debounceRestartable(
        ServiceBloc.debounceUsernameDuration,
      ),
    );
    on<ServiceUpdated>(_updateService);
    on<ServiceDeleted>(_deleteService);
    on<ServiceUndeleted>(_undeleteService);
  }

  Future<void> _createService(ServiceCreated event, Emitter<ServiceState> emit) async {
    try {
      emit(ServiceCreateInProgress());
      int serviceId = await _serviceRepository.createService(event.service);
      Map<String, dynamic> serviceMap = event.service.toMap();
      serviceMap[ServiceRepository.columnId] = serviceId;
      emit(ServiceCreateSuccess(service: Service.fromMap(serviceMap)));
      emit(ServiceCreateMessage(message: 'Created service ${event.service.toString()}'));
    } catch (e) {
      emit(ServiceCreateFailure(message: 'Can\'t create service ${event.service}', error: e));
    }
  }

  Future<void> _changeServiceName(ServiceNameChanged event, Emitter<ServiceState> emit) async {
    emit(ServiceCheckState(
      serviceName: event.serviceName,
      isCheckingServiceName: true,
      status: ServiceCheckStatus.editing,
      errorText: '',
    ));
    String? validateText = await _validateNaming(event.serviceName);

    if (validateText == null) {
      emit(ServiceCheckState(
        serviceName: event.serviceName,
        isCheckingServiceName: false,
        status: ServiceCheckStatus.editing,
        errorText: '',
      ));
    } else {
      emit(ServiceCheckState(
        serviceName: event.serviceName,
        isCheckingServiceName: false,
        status: ServiceCheckStatus.failed,
        errorText: validateText,
      ));
    }
  }

  Future<void> _updateService(ServiceUpdated event, Emitter<ServiceState> emit) async {
    try {
      emit(ServiceUpdateInProgress());
      Service serviceOut = await _serviceRepository.updateService(event.service);
      emit(ServiceUpdateSuccess(service: serviceOut));
      emit(ServiceUpdateMessage(message: 'Updated service ${serviceOut.toString()}'));
    } catch (e) {
      emit(ServiceUpdateFailure(message: 'Can\'t update service: ${event.service.toString()}!', error: e));
    }
  }

  Future<void> _deleteService(ServiceDeleted event, Emitter<ServiceState> emit) async {
    try {
      emit(ServiceDeleteInProgress());
      await _serviceRepository.softDeleteService(event.serviceId);
      emit(ServiceDeleteSuccess(serviceId: event.serviceId));
    } catch (e) {
      emit(ServiceDeleteFailure(
        serviceId: event.serviceId,
        message: 'Can\'t delete service by ID: ${event.serviceId.toString()}!',
        error: e,
      ));
    }
  }

  Future<void> _undeleteService(ServiceUndeleted event, Emitter<ServiceState> emit) async {
    try {
      emit(ServiceUndeleteInProgress());
      await _serviceRepository.softUndeleteService(event.serviceId);
      emit(ServiceUndeleteSuccess(serviceId: event.serviceId));
    } catch (e) {
      emit(ServiceUndeleteFailure(
        serviceId: event.serviceId,
        message: 'Can\'t undelete service by ID: ${event.serviceId.toString()}!',
        error: e,
      ));
    }
  }

  Future<String?> _validateNaming(String serviceName) async {
    if (serviceName.isEmpty || serviceName.contains('!')) {
      return 'Please enter name of the service';
    }

    return null;
  }
}
