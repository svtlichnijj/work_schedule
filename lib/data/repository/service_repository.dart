import 'package:work_schedule/data/models/service.dart';
import 'package:work_schedule/data/providers/firebase/cloud_firestore/service_cfs_collection.dart';
import 'package:work_schedule/data/providers/sqflite/service_dao.dart';

class ServiceRepository {
  static const columnId = 'id';
  static const columnName = 'name';
  static const columnDuration = 'duration';

  final _serviceDao = ServiceDao();
  final _serviceCfsCollection = ServiceCfsCollection();

  Stream<List<Service>> getStreamOfServices({ String? name }) {
    return _serviceCfsCollection.getStreamOfServices(name: name);
  }

  Future getAllServices({ String? nameLike }) {
    return _serviceCfsCollection.getServices(name: nameLike);
    // return _serviceDao.getServices(nameLike: nameLike);
  }

  Future createService(Service service) {
    return _serviceCfsCollection.insertService(service);
    // return _serviceDao.insertService(service);
  }

  Future updateService(Service service) {
    return _serviceCfsCollection.updateService(service);
    // return _serviceDao.updateService(service);
  }

  Future softDeleteService(String serviceName) {
    return _serviceCfsCollection.softDeleteService(serviceName);
    // return _serviceDao.softDeleteService(serviceName);
  }

  Future deleteService(String serviceName) {
    return _serviceCfsCollection.deleteService(serviceName);
    // return _serviceDao.deleteService(serviceName);
  }
}
