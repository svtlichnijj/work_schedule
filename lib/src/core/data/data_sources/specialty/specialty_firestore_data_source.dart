import 'package:work_schedule/src/core/data/data_sources/specialty/specialty_data_source.dart';
import 'package:work_schedule/src/core/data/dtos/specialty_dto.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/specialty_cfs_collection.dart';

class SpecialtyFirestoreDataSource implements SpecialtyDataSource {
  final SpecialtyCfsCollection _collection;

  SpecialtyFirestoreDataSource(this._collection);

  @override
  Stream<List<SpecialtyDto>> getStreamOfSpecialties({String? name, bool withDeleted = false}) {
    return _collection.getStreamOfSpecialties(name: name, withDeleted: withDeleted);
  }

  @override
  Future<void> forceRefresh({String? name, bool withDeleted = false}) async {
    _collection.forceRefresh(name: name, withDeleted: withDeleted);
  }

  @override
  Future<List<SpecialtyDto>> getAllSpecialties({String? nameLike, bool withDeleted = false}) {
    return _collection.getSpecialties(name: nameLike, withDeleted: withDeleted);
  }

  @override
  Future<SpecialtyDto> getSpecialty(int specialtyId) => _collection.getSpecialty(specialtyId);

  @override
  Future<int> createSpecialty(SpecialtyDto specialty) {
    return _collection.insertSpecialty(specialty);
  }

  @override
  Future<SpecialtyDto> updateSpecialty(SpecialtyDto specialty) {
    return _collection.updateSpecialty(specialty);
  }

  @override
  Future<void> softDeleteSpecialty(int specialtyId) {
    return _collection.softDeleteSpecialty(specialtyId);
  }

  @override
  Future<void> softRestoreSpecialty(int specialtyId) {
    return _collection.restoreSpecialty(specialtyId);
  }

  @override
  Future<void> deleteSpecialty(int specialtyId) {
    return _collection.deleteSpecialty(specialtyId);
  }
}
