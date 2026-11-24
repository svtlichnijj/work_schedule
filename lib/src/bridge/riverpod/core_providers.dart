import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:work_schedule/src/core/data/factory/data_layer.dart';
import 'package:work_schedule/src/core/data/factory/data_source_factory.dart';
import 'package:work_schedule/src/core/data/factory/enums/backend.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/firestore_id_generator.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/abstract_sqflite_provider.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/database_registry.dart';
import 'package:work_schedule/src/core/domain/repositories/employee_repository.dart';
import 'package:work_schedule/src/core/domain/repositories/service_repository.dart';

part 'core_providers.g.dart';

@Riverpod(keepAlive: true)
DataLayer dataLayer(Ref ref) => throw UnimplementedError('override in main()');

@Riverpod(keepAlive: true)
Backend backend(Ref ref) => ref.watch(dataLayerProvider).backend;

@Riverpod(keepAlive: true)
AbstractSqfliteProvider sqliteConnection(Ref ref) => DatabaseRegistry.instance;

@Riverpod(keepAlive: true)
FirestoreIdGenerator firestoreIdGenerator(Ref ref) => FirestoreIdGenerator(FirebaseFirestore.instance);

@Riverpod(keepAlive: true)
DataSourceFactory dataSourceFactory(Ref ref) => DataSourceFactory(ref.watch(dataLayerProvider));

@Riverpod(keepAlive: true)
EmployeeRepository employeeRepository(Ref ref) => ref.watch(dataSourceFactoryProvider).createEmployeeRepository();

@Riverpod(keepAlive: true)
ServiceRepository serviceRepository(Ref ref) => ref.watch(dataSourceFactoryProvider).createServiceRepository();
