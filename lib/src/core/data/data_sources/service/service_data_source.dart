import 'package:work_schedule/src/core/data/dtos/service_dto.dart';

abstract class ServiceDataSource {
  Future<List<ServiceDto>> getAllServices({String? nameLike, withDeleted = false});

  Future<int> createService(ServiceDto service);

  Future<ServiceDto> updateService(ServiceDto service);

  Future<void> softDeleteService(int serviceId);

  Future<void> softRestoreService(int serviceId);

  Future<void> deleteService(int serviceId);
}
