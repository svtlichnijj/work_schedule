import 'package:work_schedule/src/core/data/dtos/dtos.dart';
import 'package:work_schedule/src/core/data/dtos/service_dto.dart';
import 'package:work_schedule/src/core/data/mappers/service_mapper.dart';
import 'package:work_schedule/src/core/domain/entities/service.dart';

class ServiceDirectMapper implements ServiceMapper {
  @override
  Service toEntity(ServiceDto s) => Service(
        id: s.id <= 0 ? null : s.id,
        name: s.name,
        duration: Duration(seconds: s.duration),
        deletedAt: s.deletedAt != null ? DateTime.fromMillisecondsSinceEpoch(s.deletedAt as int) : null,
      );

  @override
  ServiceDto toDto(Service s) => ServiceDto(
        id: s.id ?? Dtos.idForCreating,
        name: s.name,
        duration: s.duration.inSeconds,
        deletedAt: s.deletedAt?.millisecondsSinceEpoch,
      );
}
