import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:work_schedule/src/core/domain/entities/specialty.dart';
import 'package:work_schedule/src/core/domain/repositories/specialty_repository.dart';

part 'specialties_list_state.dart';

class SpecialtiesListCubit extends Cubit<SpecialtiesListState> {
  final SpecialtyRepository _specialtyRepository;
  StreamSubscription<List<Specialty>>? _streamSubscription;

  SpecialtiesListCubit(this._specialtyRepository) : super(const SpecialtiesListInitial(includeDeleted: false));

  void startListening({String? nameLike}) async {
    await _streamSubscription?.cancel();

    emit(SpecialtiesListLoading(includeDeleted: state.includeDeleted));

    _streamSubscription = _specialtyRepository
        .getStreamOfSpecialties(name: nameLike, withDeleted: state.includeDeleted)
        .listen(
          (listOfSpecialtiesEvent) {
            emit(SpecialtiesListLoaded(listOfSpecialtiesEvent, includeDeleted: state.includeDeleted));
          },
          onError: (error) {
            emit(SpecialtiesListError('Can\'t listen to specialties', includeDeleted: state.includeDeleted));
          },
        );
  }

  Future<void> getSpecialtiesList(String? nameLike, bool? includeDeleted) async {
    try {
      await _specialtyRepository.refreshSpecialties(
        name: nameLike,
        withDeleted: includeDeleted ?? state.includeDeleted,
      );
    } catch (_) {
      emit(SpecialtiesListError('Can\'t get specialties', includeDeleted: includeDeleted ?? state.includeDeleted));
    }
  }

  Future<void> toggleIncludeDeleted() async {
    final reverseIncludeDeleted = !state.includeDeleted;
    emit(SpecialtiesListLoading(includeDeleted: reverseIncludeDeleted));
    await getSpecialtiesList(null, reverseIncludeDeleted);
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
