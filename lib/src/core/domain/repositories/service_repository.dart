import 'package:work_schedule/src/core/domain/entities/service.dart';

abstract class ServiceRepository {
  Future<List<Service>> getAllServices({String? nameLike, includeDeleted = false});

  Future<int> createService(Service service);

  Future<Service> updateService(Service service);

  Future<void> softDeleteService(int serviceId);

  Future<void> softRestoreService(int serviceId);

  Future<void> deleteService(int serviceId);
}
