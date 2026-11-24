import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:work_schedule/src/core/domain/blocs/common/bloc_transformer.dart';
import 'package:work_schedule/src/core/domain/entities/service.dart';
import 'package:work_schedule/src/core/domain/repositories/service_repository.dart';

part 'services_list_event.dart';
part 'services_list_state.dart';

class ServicesListBloc extends Bloc<ServicesListEvent, ServicesListState> {
  final ServiceRepository _serviceRepository;
  static const Duration debounceUsernameDuration = Duration(milliseconds: 400);

  ServicesListBloc(this._serviceRepository) : super(const ServicesListInitial(includeDeleted: false)) {
    on<ServicesListStarted>(_onStarted);
    on<ServicesListFilterNameChanged>(
      _onFilterNameChanged,
      transformer: BlocTransformer.debounceRestartable(ServicesListBloc.debounceUsernameDuration),
    );
    on<ServicesListFilterSubmitted>(_onFilterSubmitted, transformer: sequential());
    on<ServicesListToggleIncludeDeleted>(_onToggleIncludeDeleted);
  }

  Future<void> _onStarted(ServicesListStarted event, Emitter<ServicesListState> emit) async {
    emit(ServicesListLoading(includeDeleted: state.includeDeleted));
    try {
      final services = await _serviceRepository.getAllServices(
        nameLike: event.nameLike,
        includeDeleted: state.includeDeleted,
      );
      emit(ServicesListLoaded(services, includeDeleted: state.includeDeleted));
    } catch (e) {
      emit(ServicesListError('Failed to fetch services', includeDeleted: state.includeDeleted));
    }
  }

  Future<void> _onFilterNameChanged(ServicesListFilterNameChanged event, Emitter<ServicesListState> emit) async {
    String serviceName = event.serviceName;
    List<Service> currentServices = _getCurrentServices();

    emit(
      ServicesListFilterState(
        serviceName: serviceName,
        services: currentServices,
        includeDeleted: state.includeDeleted,
        isCheckingServiceName: true,
        status: ServicesListFilterStatus.editing,
        errorText: '',
      ),
    );
    String? validateText = await _validateSearch(serviceName);

    emit(
      ServicesListFilterState(
        serviceName: serviceName,
        services: currentServices,
        includeDeleted: state.includeDeleted,
        isCheckingServiceName: false,
        status: validateText == null ? ServicesListFilterStatus.editing : ServicesListFilterStatus.failed,
        errorText: validateText ?? '',
      ),
    );
  }

  Future<void> _onFilterSubmitted(ServicesListFilterSubmitted event, Emitter<ServicesListState> emit) async {
    final String serviceName = event.serviceName;
    List<Service> currentServices = _getCurrentServices();

    emit(
      ServicesListFilterState(
        serviceName: serviceName,
        services: currentServices,
        includeDeleted: state.includeDeleted,
        isCheckingServiceName: false,
        status: ServicesListFilterStatus.submitting,
        errorText: '',
      ),
    );

    try {
      final List<Service> filteredServices = await _serviceRepository.getAllServices(
        nameLike: event.serviceName,
        includeDeleted: state.includeDeleted,
      );
      emit(
        ServicesListFilterState(
          serviceName: serviceName,
          services: filteredServices,
          includeDeleted: state.includeDeleted,
          isCheckingServiceName: false,
          status: ServicesListFilterStatus.filtered,
          errorText: '',
        ),
      );
    } catch (e) {
      emit(
        ServicesListFilterState(
          serviceName: serviceName,
          services: currentServices,
          includeDeleted: state.includeDeleted,
          isCheckingServiceName: false,
          status: ServicesListFilterStatus.failed,
          errorText: e.toString(),
        ),
      );
    }
  }

  List<Service> _getCurrentServices() {
    List<Service> currentServices = [];

    if (state is ServicesListLoaded) {
      currentServices = (state as ServicesListLoaded).services;
    } else if (state is ServicesListFilterState) {
      currentServices = (state as ServicesListFilterState).services;
    }

    return currentServices;
  }

  Future<String?> _validateSearch(String? nameLike) async {
    if (nameLike == null || nameLike.isEmpty) return null;
    return nameLike.contains('@') ? 'Do not use the @ char.' : null;
  }

  Future<void> _onToggleIncludeDeleted(ServicesListToggleIncludeDeleted event, Emitter<ServicesListState> emit) async {
    final previousState = state;
    final reverseIncludeDeleted = !state.includeDeleted;

    emit(ServicesListLoading(includeDeleted: reverseIncludeDeleted));
    try {
      final services = await _serviceRepository.getAllServices(
        nameLike: previousState is ServicesListFilterState ? previousState.serviceName : null,
        includeDeleted: reverseIncludeDeleted,
      );

      if (previousState is ServicesListLoaded) {
        emit(ServicesListLoaded(services, includeDeleted: reverseIncludeDeleted));
      } else if (previousState is ServicesListFilterState) {
        emit(
          ServicesListFilterState(
            serviceName: previousState.serviceName,
            services: services,
            includeDeleted: reverseIncludeDeleted,
            isCheckingServiceName: previousState.isCheckingServiceName,
            status: previousState.status,
            errorText: previousState.errorText,
          ),
        );
      }
    } catch (e) {
      emit(ServicesListError(e.toString(), includeDeleted: reverseIncludeDeleted));
    }
  }
}
