import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work_schedule/src/core/data/models/specialty.dart';
import 'package:work_schedule/src/core/data/repositories/specialty_repository.dart';

part 'specialties_list_state.dart';

class SpecialtiesListCubit extends Cubit<SpecialtiesListState> {
  static final _specialtyRepository = SpecialtyRepository();
  StreamSubscription<List<Specialty>>? _streamSubscription;

  SpecialtiesListCubit() : super(const SpecialtiesListInitial());

  Stream<List<Specialty>> _getStreamOfSpecialties({String? name}) {
    return _specialtyRepository.getStreamOfSpecialties(name: name).asBroadcastStream();
  }

  void startListening({String? nameLike}) async {
    if (!await _getStreamOfSpecialties(name: nameLike).isEmpty) {
      _streamSubscription = _getStreamOfSpecialties(name: nameLike).listen((listOfSpecialtiesEvent) {
        _emitListOfSpecialties(listOfSpecialtiesEvent);
      });
    } else {
      await getSpecialtiesList(nameLike);
    }
  }

  Future<void> getSpecialtiesList(String? nameLike) async {
    try {
      _emitListOfSpecialties(await _specialtyRepository.getAllSpecialties(nameLike: nameLike));
    } catch (_) {
      emit(const SpecialtiesListError('Can\'t get specialties'));
    }
  }

  void _emitListOfSpecialties(List<Specialty> listOfSpecialties) {
    emit(const SpecialtiesListLoading());
    emit(SpecialtiesListLoaded(listOfSpecialties));
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
