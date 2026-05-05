import 'package:work_schedule/src/core/data/dtos/dtos.dart';
import 'package:work_schedule/src/core/data/dtos/specialty_dto.dart';
import 'package:work_schedule/src/core/data/mappers/specialty_mapper.dart';
import 'package:work_schedule/src/core/domain/entities/specialty.dart';

class SpecialtyDirectMapper implements SpecialtyMapper {
  @override
  Specialty toEntity(SpecialtyDto s) => Specialty(
        id: s.id <= 0 ? null : s.id,
        name: s.name,
        deletedAt: s.deletedAt == null ? null : DateTime.fromMillisecondsSinceEpoch(s.deletedAt!),
      );

  @override
  SpecialtyDto toDto(Specialty s) => SpecialtyDto(
        id: s.id ?? Dtos.idForCreating,
        name: s.name,
        deletedAt: s.deletedAt?.millisecondsSinceEpoch,
      );
}
