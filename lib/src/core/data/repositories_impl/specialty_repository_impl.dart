import 'package:flutter/foundation.dart';

import 'package:work_schedule/src/core/data/data_sources/specialty/specialty_data_source.dart';
import 'package:work_schedule/src/core/data/mappers/specialty_mapper.dart';
import 'package:work_schedule/src/core/domain/entities/specialty.dart';
import 'package:work_schedule/src/core/domain/repositories/specialty_repository.dart';

class SpecialtyRepositoryImpl implements SpecialtyRepository {
  final SpecialtyDataSource _ds;
  final SpecialtyMapper _mapper;

  SpecialtyRepositoryImpl(this._ds, this._mapper);

  @override
  Stream<List<Specialty>> getStreamOfSpecialties({String? name, bool withDeleted = false}) {
    return _ds
        .getStreamOfSpecialties(name: name, withDeleted: withDeleted)
        .distinct((prev, next) => listEquals(prev, next))
        .map((dtos) => dtos.map(_mapper.toEntity).toList());
    // .distinct((prev, next) => listEquals(prev, next)); // and add import 'package:flutter/foundation.dart';
  }

  @override
  Future<void> refreshSpecialties({String? name, bool withDeleted = false}) async {
    await _ds.forceRefresh(name: name, withDeleted: withDeleted);
  }

  @override
  Future<List<Specialty>> getAllSpecialties({String? nameLike, bool withDeleted = false}) async {
    return await _ds
        .getAllSpecialties(nameLike: nameLike, withDeleted: withDeleted)
        .then((dtos) => dtos.map(_mapper.toEntity).toList());
  }

  @override
  Future<Specialty> getSpecialty(int specialtyId) async {
    return _mapper.toEntity(await _ds.getSpecialty(specialtyId));
  }

  @override
  Future<int> createSpecialty(Specialty specialty) async {
    return await _ds.createSpecialty(_mapper.toDto(specialty));
  }

  @override
  Future<Specialty> updateSpecialty(Specialty specialty) async {
    return _mapper.toEntity(await _ds.updateSpecialty(_mapper.toDto(specialty)));
  }

  @override
  Future<void> softDeleteSpecialty(int specialtyId) async {
    await _ds.softDeleteSpecialty(specialtyId);
  }

  @override
  Future<void> softRestoreSpecialty(int specialtyId) async {
    await _ds.softRestoreSpecialty(specialtyId);
  }

  @override
  Future<void> deleteSpecialty(int specialtyId) async {
    await _ds.deleteSpecialty(specialtyId);
  }
}
