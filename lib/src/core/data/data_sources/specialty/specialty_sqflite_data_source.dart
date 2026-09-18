import 'package:work_schedule/src/core/data/data_sources/specialty/specialty_data_source.dart';
import 'package:work_schedule/src/core/data/dtos/specialty_dto.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/specialty_dao.dart';

class SpecialtySqfliteDataSource implements SpecialtyDataSource {
  final SpecialtyDao _specialtyDao;

  SpecialtySqfliteDataSource(this._specialtyDao);

  @override
  Stream<List<SpecialtyDto>> getStreamOfSpecialties({String? name, bool withDeleted = false}) {
    return _specialtyDao.getStreamOfSpecialties(name: name, withDeleted: withDeleted);
  }

  @override
  Future<void> forceRefresh({String? name, bool withDeleted = false}) async {
    return await _specialtyDao.forceRefresh(name: name, withDeleted: withDeleted);
  }

  @override
  Future<List<SpecialtyDto>> getAllSpecialties({String? nameLike, bool withDeleted = false}) async {
    return await _specialtyDao.getSpecialties(nameLike: nameLike, withDeleted: withDeleted);
  }

  @override
  Future<SpecialtyDto> getSpecialty(int specialtyId) async {
    return await _specialtyDao.getSpecialty(specialtyId);
  }

  @override
  Future<int> createSpecialty(SpecialtyDto specialty) async {
    return await _specialtyDao.insertSpecialty(specialty);
  }

  @override
  Future<SpecialtyDto> updateSpecialty(SpecialtyDto specialty) async {
    await _specialtyDao.updateSpecialty(specialty);
    return specialty;
  }

  @override
  Future<void> softDeleteSpecialty(int specialtyId) async {
    return await _specialtyDao.softDeleteSpecialty(specialtyId);
  }

  @override
  Future<void> softRestoreSpecialty(int specialtyId) async {
    return await _specialtyDao.restoreSpecialty(specialtyId);
  }

  @override
  Future<void> deleteSpecialty(int specialtyId) async {
    await _specialtyDao.deleteSpecialty(specialtyId);
  }
}
