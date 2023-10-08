import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work_schedule/src/core/data/models/service.dart';
import 'package:work_schedule/src/core/data/repositories/service_repository.dart';
import 'package:work_schedule/src/core/domain/blocs/common/bloc_transformer.dart';

part 'services_list_event.dart';
part 'services_list_state.dart';

class ServicesListBloc extends Bloc<ServicesListEvent, ServicesListState> {
  static final _serviceRepository = ServiceRepository();

  StreamSubscription<List<Service>>? _streamSubscription;
  List<Service> _listOfServices = [];

  // How long to wait after the last keypress event before checking username availability.
  static const Duration debounceUsernameDuration = Duration(milliseconds: 400);

  ServicesListBloc() : super(const ServicesListInitial()) {
    on<ServicesListStarted>(_startListening);
    on<ServicesListGot>(_getServicesList);
    on<ServicesListFilterNameChanged>(
      _getServicesListFiltered,
      transformer: BlocTransformer.debounceRestartable(
        ServicesListBloc.debounceUsernameDuration,
      ),
    );
    on<ServicesListFilterSubmitted>(
      _getServicesListSubmitted,
      transformer: sequential(),
    );
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> _getStreamOfSnapshots({String? name}) {
    return _serviceRepository.getStreamOfSnapshots(name: name).asBroadcastStream();
  }

  Stream<List<Service>> _getStreamOfServices({String? name}) {
    return _serviceRepository.getStreamOfServices(name: name).asBroadcastStream();
  }

  Future<void> _startListening(ServicesListStarted event, Emitter<ServicesListState> emit) async {
    if (!await _getStreamOfSnapshots(name: event.nameLike).isEmpty) {
      emit(const ServicesListLoading());
      Stream<List<Service>> streamListOfServices = _getStreamOfServices(name: event.nameLike);
      try {
        _listOfServices = [];
        await for (final listOfServices in streamListOfServices) {
          _listOfServices.addAll(listOfServices);
          emit(ServicesListLoaded(listOfServices));
        }
      } catch (e) {
        emit(const ServicesListError('Failed to fetch services'));
      }

      _streamSubscription = streamListOfServices.listen((listOfServicesEvent) {
        if (emit.isDone) {
          emit(ServicesListLoaded(listOfServicesEvent));
        }
      });
    } else {
      await _getServicesList(ServicesListGot(nameLike: event.nameLike), emit);
    }
  }

  Future<void> _getServicesList(ServicesListGot event, Emitter<ServicesListState> emit) async {
    emit(const ServicesListLoading());

    if (event.nameLike!.isNotEmpty) {
      String? validateResult = await _validateSearch(event.nameLike);

      if (validateResult != null && validateResult.isNotEmpty) {
        emit(ServicesListError(validateResult));
        return;
      }
    }

    List<Service> listOfServices;

    if (event.nameLike!.isNotEmpty) {
      listOfServices = await _serviceRepository.getAllServices(nameLike: event.nameLike);
    } else {
      listOfServices = await _serviceRepository.getAllServices(nameLike: null);
    }

    emit(ServicesListLoaded(listOfServices));
  }

  Future<void> _getServicesListFiltered(ServicesListFilterNameChanged event, Emitter<ServicesListState> emit) async {
    String serviceName = event.serviceName;
    emit(ServicesListFilterState(
      serviceName: serviceName,
      services: _listOfServices,
      isCheckingServiceName: true,
      status: ServicesListFilterStatus.editing,
      errorText: '',
    ));
    String? validateText = await _validateSearch(serviceName);

    if (validateText == null) {
      emit(ServicesListFilterState(
        serviceName: serviceName,
        services: _listOfServices,
        isCheckingServiceName: false,
        status: ServicesListFilterStatus.editing,
        errorText: '',
      ));
    } else {
      emit(ServicesListFilterState(
        serviceName: serviceName,
        services: _listOfServices,
        isCheckingServiceName: false,
        status: ServicesListFilterStatus.failed,
        errorText: validateText,
      ));
    }
  }

  Future<void> _getServicesListSubmitted(ServicesListFilterSubmitted event, Emitter<ServicesListState> emit) async {
    String serviceName = event.serviceName;
    emit(ServicesListFilterState(
      serviceName: serviceName,
      services: _listOfServices,
      isCheckingServiceName: false,
      status: ServicesListFilterStatus.submitting,
      errorText: '',
    ));

    try {
      List<Service> listOfServices = await _serviceRepository.getAllServices(nameLike: event.serviceName);
      emit(ServicesListFilterState(
        services: listOfServices,
        serviceName: serviceName,
        isCheckingServiceName: false,
        status: ServicesListFilterStatus.filtered,
        errorText: '',
      ));
      _listOfServices = listOfServices;
    } catch (e) {
      emit(ServicesListFilterState(
        serviceName: serviceName,
        services: _listOfServices,
        isCheckingServiceName: false,
        status: ServicesListFilterStatus.failed,
        errorText: e.toString(),
      ));
    }
  }

  Future<String?> _validateSearch(String? nameLike) async {
    return nameLike!.contains('@') ? 'Do not use the @ char.' : null;
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
