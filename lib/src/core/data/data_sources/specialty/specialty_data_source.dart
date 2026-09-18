import 'package:work_schedule/src/core/data/dtos/specialty_dto.dart';

abstract class SpecialtyDataSource {
  Stream<List<SpecialtyDto>> getStreamOfSpecialties({String? name, bool withDeleted = false});

  Future<void> forceRefresh({String? name, bool withDeleted = false});

  Future<List<SpecialtyDto>> getAllSpecialties({String? nameLike, bool withDeleted = false});

  Future<SpecialtyDto> getSpecialty(int specialtyId);

  Future<int> createSpecialty(SpecialtyDto specialty);

  Future<SpecialtyDto> updateSpecialty(SpecialtyDto specialty);

  Future<void> softDeleteSpecialty(int specialtyId);

  Future<void> softRestoreSpecialty(int specialtyId);

  Future<void> deleteSpecialty(int specialtyId);
}
