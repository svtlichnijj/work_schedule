import 'package:work_schedule/src/core/data/dtos/specialty_dto.dart';
import 'package:work_schedule/src/core/domain/entities/specialty.dart';

abstract class SpecialtyMapper {
  Specialty toEntity(SpecialtyDto dto);

  SpecialtyDto toDto(Specialty entity);
}
