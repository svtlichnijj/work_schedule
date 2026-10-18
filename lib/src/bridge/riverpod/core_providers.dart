import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:work_schedule/src/core/data/factory/data_layer.dart';
import 'package:work_schedule/src/core/data/factory/enums/backend.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/firestore_id_generator.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/abstract_sqflite_provider.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/database_registry.dart';

part 'core_providers.g.dart';

@Riverpod(keepAlive: true)
DataLayer dataLayer(Ref ref) => throw UnimplementedError('override in main()');

@Riverpod(keepAlive: true)
Backend backend(Ref ref) => ref.watch(dataLayerProvider).backend;

@Riverpod(keepAlive: true)
AbstractSqfliteProvider sqliteConnection(Ref ref) => DatabaseRegistry.instance;

@Riverpod(keepAlive: true)
FirestoreIdGenerator firestoreIdGenerator(Ref ref) => FirestoreIdGenerator(FirebaseFirestore.instance);
