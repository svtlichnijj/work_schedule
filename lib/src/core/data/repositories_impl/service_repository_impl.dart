import 'package:work_schedule/src/core/data/data_sources/service/service_data_source.dart';
import 'package:work_schedule/src/core/data/mappers/service_mapper.dart';
import 'package:work_schedule/src/core/domain/entities/service.dart';
import 'package:work_schedule/src/core/domain/repositories/service_repository.dart';

class ServiceRepositoryImpl implements ServiceRepository {
  final ServiceDataSource _ds;
  final ServiceMapper _mapper;

  ServiceRepositoryImpl(this._ds, this._mapper);

  @override
  Future<List<Service>> getAllServices({String? nameLike, includeDeleted = false}) async {
    return await _ds
        .getAllServices(nameLike: nameLike, withDeleted: includeDeleted)
        .then((value) => value.map(_mapper.toEntity).toList());
  }

  @override
  Future<int> createService(Service service) async {
    return await _ds.createService(_mapper.toDto(service));
  }

  @override
  Future<Service> updateService(Service service) async {
    return _mapper.toEntity(await _ds.updateService(_mapper.toDto(service)));
  }

  @override
  Future<void> softDeleteService(int serviceId) async {
    await _ds.softDeleteService(serviceId);
  }

  @override
  Future<void> softRestoreService(int serviceId) async {
    await _ds.softRestoreService(serviceId);
  }

  @override
  Future<void> deleteService(int serviceId) async {
    await _ds.deleteService(serviceId);
  }
}
