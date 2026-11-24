import 'package:work_schedule/src/core/data/data_sources/employee/employee_firestore_data_source.dart';
import 'package:work_schedule/src/core/data/data_sources/employee/employee_sqflite_data_source.dart';
import 'package:work_schedule/src/core/data/data_sources/service/service_firestore_data_source.dart';
import 'package:work_schedule/src/core/data/data_sources/service/service_sqflite_data_source.dart';
import 'package:work_schedule/src/core/data/data_sources/specialty/specialty_firestore_data_source.dart';
import 'package:work_schedule/src/core/data/data_sources/specialty/specialty_sqflite_data_source.dart';
import 'package:work_schedule/src/core/data/factory/data_layer.dart';
import 'package:work_schedule/src/core/data/factory/enums/backend.dart';
import 'package:work_schedule/src/core/data/mappers/employee_direct_mapper.dart';
import 'package:work_schedule/src/core/data/mappers/employee_mapper.dart';
import 'package:work_schedule/src/core/data/mappers/service_direct_mapper.dart';
import 'package:work_schedule/src/core/data/mappers/service_mapper.dart';
import 'package:work_schedule/src/core/data/mappers/specialty_direct_mapper.dart';
import 'package:work_schedule/src/core/data/mappers/specialty_mapper.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/employee_cfs_collection.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/service_cfs_collection.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/specialty_cfs_collection.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/employee_dao.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/service_dao.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/specialty_dao.dart';
import 'package:work_schedule/src/core/data/repositories_impl/employee_repository_impl.dart';
import 'package:work_schedule/src/core/data/repositories_impl/service_repository_impl.dart';
import 'package:work_schedule/src/core/data/repositories_impl/specialty_repository_impl.dart';
import 'package:work_schedule/src/core/domain/repositories/employee_repository.dart';
import 'package:work_schedule/src/core/domain/repositories/service_repository.dart';
import 'package:work_schedule/src/core/domain/repositories/specialty_repository.dart';

class DataSourceFactory {
  final DataLayer dataLayer;

  DataSourceFactory(this.dataLayer);

  EmployeeRepository createEmployeeRepository() {
    final EmployeeMapper employeeMapper = EmployeeDirectMapper();
    return switch (dataLayer.backend) {
      Backend.sqflite => EmployeeRepositoryImpl(EmployeeSqfliteDataSource(EmployeeDao()), employeeMapper),
      Backend.firestore => EmployeeRepositoryImpl(EmployeeFirestoreDataSource(EmployeeCfsCollection()), employeeMapper),
      // Backend.sync => OfflineFirstEmployeeRepository(
      //     employeeMapper,
      //     localDataSource: EmployeeSqfliteDataSource(EmployeeDao()),
      //     remoteDataSource: EmployeeFirestoreDataSource(EmployeeCfsCollection()),
      //   ),
    };
  }

  SpecialtyRepository createSpecialtyRepository() {
    final SpecialtyMapper specialtyMapper = SpecialtyDirectMapper();
    switch (dataLayer.backend) {
      case Backend.sqflite:
        return SpecialtyRepositoryImpl(SpecialtySqfliteDataSource(SpecialtyDao()), specialtyMapper);
      case Backend.firestore:
        return SpecialtyRepositoryImpl(SpecialtyFirestoreDataSource(SpecialtyCfsCollection()), specialtyMapper);
    }
  }

  ServiceRepository createServiceRepository() {
    final ServiceMapper serviceMapper = ServiceDirectMapper();
    switch (dataLayer.backend) {
      case Backend.sqflite:
        return ServiceRepositoryImpl(ServiceSqfliteDataSource(ServiceDao()), serviceMapper);
      case Backend.firestore:
        return ServiceRepositoryImpl(ServiceFirestoreDataSource(ServiceCfsCollection()), serviceMapper);
    }
  }
}
