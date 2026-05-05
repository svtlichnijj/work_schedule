import 'package:work_schedule/src/core/data/dtos/service_dto.dart';
import 'package:work_schedule/src/core/domain/entities/service.dart';

abstract class ServiceMapper {
  Service toEntity(ServiceDto dto);

  ServiceDto toDto(Service entity);
}
