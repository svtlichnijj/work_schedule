import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:work_schedule/src/core/data/models/service.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/service_cfs_collection.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/service_dao.dart';

class ServiceRepository {
  static const columnId = 'id';
  static const columnName = 'name';
  static const columnDuration = 'duration';

  final _serviceDao = ServiceDao();
  final _serviceCfsCollection = ServiceCfsCollection();

  Stream<QuerySnapshot<Map<String, dynamic>>> getStreamOfSnapshots({String? name}) {
    return _serviceCfsCollection.getStreamOfSnapshots(name: name);
  }

  Stream<List<Service>> getStreamOfServices({String? name}) {
    return _serviceCfsCollection.getStreamOfServices(name: name);
  }

  Future<List<Service>> getAllServices({String? nameLike}) async {
    return await _serviceCfsCollection.getServices(name: nameLike);
    // return _serviceDao.getServices(nameLike: nameLike);
  }

  Future<int> createService(Service service) async {
    return await _serviceCfsCollection.insertService(service);
    // return _serviceDao.insertService(service);
  }

  Future<Service> updateService(Service service) async {
    return await _serviceCfsCollection.updateService(service);
    // return _serviceDao.updateService(service);
  }

  Future<void> softDeleteService(int serviceId) async {
    await _serviceCfsCollection.softDeleteService(serviceId);
    // await _serviceDao.softDeleteService(serviceId);
  }

  Future<void> softUndeleteService(int serviceId) async {
    await _serviceCfsCollection.softUndeleteService(serviceId);
    // await _serviceDao.softUndeleteService(serviceId);
  }

  Future<void> deleteService(int serviceId) async {
    await _serviceCfsCollection.deleteService(serviceId);
    // await _serviceDao.deleteService(serviceId);
  }
}
