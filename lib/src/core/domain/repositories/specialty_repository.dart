import 'package:work_schedule/src/core/domain/entities/specialty.dart';

abstract class SpecialtyRepository {
  Stream<List<Specialty>> getStreamOfSpecialties({String? name, bool withDeleted = false});

  Future<void> refreshSpecialties({String? name, bool withDeleted = false});

  Future<List<Specialty>> getAllSpecialties({String? nameLike, bool withDeleted = false});

  Future<Specialty> getSpecialty(int specialtyId);

  Future<int> createSpecialty(Specialty specialty);

  Future<Specialty> updateSpecialty(Specialty specialty);

  Future<void> softDeleteSpecialty(int specialtyId);

  Future<void> softRestoreSpecialty(int specialtyId);

  Future<void> deleteSpecialty(int specialtyId);
}
