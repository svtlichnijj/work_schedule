import 'package:work_schedule/data/models/specialty.dart';
import 'package:work_schedule/data/providers/sqflite/specialty_dao.dart';
import 'package:work_schedule/data/repository/mixins/foreign_repository.dart';

class SpecialtyRepository with ForeignRepository {
  static const columnId = 'id';
  static const columnName = 'name';

  @override
  String get joinAlias => 'specialty';

  final SpecialtyDao specialtyDao = SpecialtyDao();

  Future getAllSpecialties({String? nameLike}) => specialtyDao.getSpecialties(nameLike: nameLike);

  Future getSpecialty(int specialtyId) => specialtyDao.getSpecialty(specialtyId);

  Future createSpecialty(Specialty specialty) => specialtyDao.upsertSpecialty(specialty);

  Future updateSpecialty(Specialty specialty) => specialtyDao.upsertSpecialty(specialty);

  Future softDeleteSpecialty(int specialtyId) => specialtyDao.softDeleteSpecialty(specialtyId);

  Future deleteSpecialty(int specialtyId) => specialtyDao.deleteSpecialty(specialtyId);
}
