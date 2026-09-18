import 'package:work_schedule/src/core/data/data_sources/service/service_data_source.dart';
import 'package:work_schedule/src/core/data/dtos/service_dto.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/service_cfs_collection.dart';

class ServiceFirestoreDataSource implements ServiceDataSource {
  final ServiceCfsCollection _collection;

  ServiceFirestoreDataSource(this._collection);

  @override
  Future<List<ServiceDto>> getAllServices({String? nameLike, withDeleted = false}) async {
    return await _collection.getServices(name: nameLike, withDeleted: withDeleted);
  }

  @override
  Future<int> createService(ServiceDto service) async {
    return await _collection.insertService(service);
  }

  @override
  Future<ServiceDto> updateService(ServiceDto service) async {
    return await _collection.updateService(service);
  }

  @override
  Future<void> softDeleteService(int serviceId) async {
    return await _collection.softDeleteService(serviceId);
  }

  @override
  Future<void> softRestoreService(int serviceId) async {
    return await _collection.softRestoreService(serviceId);
  }

  @override
  Future<void> deleteService(int serviceId) async {
    return await _collection.deleteService(serviceId);
  }
}
