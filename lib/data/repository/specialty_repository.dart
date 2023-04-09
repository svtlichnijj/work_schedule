import 'package:work_schedule/data/models/specialty.dart';
import 'package:work_schedule/data/providers/firebase/cloud_firestore/specialty_cfs_collection.dart';
import 'package:work_schedule/data/providers/sqflite/specialty_dao.dart';
import 'package:work_schedule/data/repository/mixins/foreign_repository.dart';

class SpecialtyRepository with ForeignRepository {
  static const columnId = 'id';
  static const columnName = 'name';

  @override
  String get joinAlias => 'specialty';

  final SpecialtyDao _specialtyDao = SpecialtyDao();
  final SpecialtyCfsCollection _specialtyCfsCollection = SpecialtyCfsCollection();

  Stream<List<Specialty>> getStreamOfSpecialties({ String? name }) {
    return _specialtyCfsCollection.getStreamOfSpecialties(name: name);
  }

  Future getAllSpecialties({String? nameLike}) {
    return _specialtyCfsCollection.getSpecialties(name: nameLike);
    // return _specialtyDao.getSpecialties(nameLike: nameLike);
  }

  Future getSpecialty(int specialtyId) {
    return _specialtyCfsCollection.getSpecialty(specialtyId);
    // return _specialtyDao.getSpecialty(specialtyId);
  }

  Future createSpecialty(Specialty specialty) {
    return _specialtyCfsCollection.insertSpecialty(specialty);
    // return _specialtyDao.upsertSpecialty(specialty);
  }

  Future updateSpecialty(Specialty specialty) {
    return _specialtyCfsCollection.updateSpecialty(specialty);
    // return _specialtyDao.upsertSpecialty(specialty);
  }

  Future softDeleteSpecialty(String specialtyName) {
    return _specialtyCfsCollection.softDeleteSpecialty(specialtyName);
    // return _specialtyDao.softDeleteSpecialty(specialtyName);
  }

  Future deleteSpecialty(String specialtyName) {
    return _specialtyCfsCollection.deleteSpecialty(specialtyName);
    // return _specialtyDao.deleteSpecialty(specialtyName);
  }
}
