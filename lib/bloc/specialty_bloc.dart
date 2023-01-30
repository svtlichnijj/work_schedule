import 'dart:async';

import 'package:work_schedule/data/models/specialty.dart';
import 'package:work_schedule/data/repository/specialty_repository.dart';
import 'package:work_schedule/enums/crud_menu_items.dart';

class SpecialtyBloc {
  static final _specialtyRepository = SpecialtyRepository();

  static StreamController<List<Specialty>> _specialtyController = StreamController<List<Specialty>>.broadcast();

  Stream<List<Specialty>> get specialties => _specialtyController.stream;

  SpecialtyBloc() {
    getSpecialties();
  }

  Future<void> getSpecialties({String? nameLike}) async {
    if (_specialtyController.isClosed) {
      _specialtyController = StreamController<List<Specialty>>.broadcast();
    }

    _specialtyController.sink.add(await _specialtyRepository.getAllSpecialties(nameLike: nameLike));
  }

  void addSpecialty(Specialty specialty) async {
    await _specialtyRepository.createSpecialty(specialty);
    getSpecialties();
  }

  void updateSpecialty(Specialty specialty) async {
    await _specialtyRepository.updateSpecialty(specialty);
    getSpecialties();
  }

  void softDeleteSpecialty(int id) async {
    await _specialtyRepository.softDeleteSpecialty(id);
    getSpecialties();
  }

  void deleteSpecialty(int id) async {
    await _specialtyRepository.deleteSpecialty(id);
    getSpecialties();
  }

  Future<void> runMethod(CrudMenuItems crudMenuItem, Iterable<Object?>? positionalArguments) async {
    switch (crudMenuItem) {
      case CrudMenuItems.create:
        addSpecialty(positionalArguments!.first as Specialty);
        break;
      case CrudMenuItems.read:
        getSpecialties(nameLike: positionalArguments!.first as String);
        break;
      case CrudMenuItems.edit:
        updateSpecialty(positionalArguments!.first as Specialty);
        break;
      case CrudMenuItems.delete:
        softDeleteSpecialty(positionalArguments!.first as int);
        break;
      default:
        throw ArgumentError.value(crudMenuItem, 'name');
    }
  }

  dispose() {
    _specialtyController.close();
  }
}
