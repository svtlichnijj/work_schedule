import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work_schedule/src/core/data/models/specialty.dart';
import 'package:work_schedule/src/core/data/repositories/specialty_repository.dart';

part 'specialty_state.dart';

class SpecialtyCubit extends Cubit<SpecialtyState> {
  static final _specialtyRepository = SpecialtyRepository();

  SpecialtyCubit() : super(SpecialtyInitial());

  Future<void> createSpecialty(Specialty specialty) async {
    try {
      emit(SpecialtyCreateInProgress());
      int specialtyId = await _specialtyRepository.createSpecialty(specialty);
      emit(SpecialtyCreateSuccess(specialtyId: specialtyId));
    } catch (_) {
      emit(SpecialtyCreateFailure(message: 'Can\'t create specialty with name $specialty'));
    }
  }

  Future<void> getSpecialty(int specialtyId) async {
    try {
      emit(SpecialtyLoadInProgress());
      Specialty specialty = await _specialtyRepository.getSpecialty(specialtyId);
      emit(SpecialtyLoadSuccess(specialty: specialty));
    } catch (_) {
      emit(SpecialtyLoadFailure(message: 'Can\'t get specialty by ID: ${specialtyId.toString()}!'));
    }
  }

  Future<void> updateSpecialty(Specialty specialtyIn) async {
    try {
      emit(SpecialtyUpdateInProgress());
      Specialty specialtyOut = await _specialtyRepository.updateSpecialty(specialtyIn);
      emit(SpecialtyUpdateSuccess(specialty: specialtyOut));
    } catch (_) {
      emit(SpecialtyUpdateFailure(message: 'Can\'t update specialty: ${specialtyIn.toString()}!'));
    }
  }

  Future<void> deleteSpecialty(int specialtyId) async {
    try {
      emit(SpecialtyDeleteInProgress());
      await _specialtyRepository.softDeleteSpecialty(specialtyId);
      emit(SpecialtyDeleteSuccess());
    } catch (_) {
      emit(SpecialtyDeleteFailure(message: 'Can\'t delete specialty by ID: ${specialtyId.toString()}!'));
    }
  }
}
