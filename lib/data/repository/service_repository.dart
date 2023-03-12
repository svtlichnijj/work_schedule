import 'dart:async';

import 'package:work_schedule/data/providers/firebase/cloud_firestore/service_cfs_collection.dart';
import 'package:work_schedule/data/providers/sqflite/service_dao.dart';
import 'package:work_schedule/data/models/service.dart';

class ServiceRepository {
  static const columnId = 'id';
  static const columnName = 'name';
  static const columnDuration = 'duration';

  final serviceDao = ServiceDao();
  final serviceCfsCollection = ServiceCfsCollection();

  Stream<List<Service>> getStreamOfServices({ String? name }) {
    return serviceCfsCollection.getStreamOfServices(name: name);
  }

  Future getAllServices({ String? nameLike }) {
    return serviceCfsCollection.getServices(name: nameLike);
    // return serviceDao.getServices(nameLike: nameLike);
  }

  Future createService(Service service) {
    return serviceCfsCollection.insertService(service);
    // return serviceDao.insertService(service);
  }

  Future updateService(Service service, Service prevService) {
    return serviceCfsCollection.updateService(service, prevService);
    // return serviceDao.updateService(service);
  }

  Future softDeleteService(String serviceName) {
    return serviceCfsCollection.softDeleteService(serviceName);
    // return serviceDao.softDeleteService(serviceName);
  }

  Future deleteService(String serviceName) {
    return serviceCfsCollection.deleteService(serviceName);
    // return serviceDao.deleteService(serviceName);
  }
}
