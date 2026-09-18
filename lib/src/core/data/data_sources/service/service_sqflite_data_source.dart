import 'package:work_schedule/src/core/data/data_sources/service/service_data_source.dart';
import 'package:work_schedule/src/core/data/dtos/service_dto.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/service_dao.dart';

class ServiceSqfliteDataSource implements ServiceDataSource {
  final ServiceDao _serviceDao;

  ServiceSqfliteDataSource(this._serviceDao);

  @override
  Future<List<ServiceDto>> getAllServices({String? nameLike, withDeleted = false}) async {
    return await _serviceDao.getServices(nameLike: nameLike, withDeleted: withDeleted);
  }

  @override
  Future<int> createService(ServiceDto service) async {
    return await _serviceDao.insertService(service);
  }

  @override
  Future<ServiceDto> updateService(ServiceDto service) async {
    return await _serviceDao.updateService(service);
  }

  @override
  Future<void> softDeleteService(int serviceId) async {
    await _serviceDao.softDeleteService(serviceId);
  }

  @override
  Future<void> softRestoreService(int serviceId) async {
    await _serviceDao.softRestoreService(serviceId);
  }

  @override
  Future<void> deleteService(int serviceId) async {
    await _serviceDao.deleteService(serviceId);
  }
}
