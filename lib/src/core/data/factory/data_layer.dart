import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:work_schedule/firebase_options.dart';
import 'package:work_schedule/src/core/data/bootstrap/data_module.dart';
import 'package:work_schedule/src/core/data/bootstrap/firestore_migrator.dart';
import 'package:work_schedule/src/core/data/factory/enums/backend.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/work_schedule_firestore_collection.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/database_registry.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/work_schedule_sqflite_provider.dart';

class DataLayer {
  final Backend backend;

  const DataLayer._({required this.backend});

  static Future<DataLayer> init({Backend? backend, List<DataModule> modules = const []}) async {
    final selectedBackend = backend ?? BackendX.parse(const String.fromEnvironment('BACKEND', defaultValue: 'sqflite'));

    switch (selectedBackend) {
      case Backend.firestore:
        await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
        await WorkScheduleFirestoreCollection().seed();
        await FirestoreMigrator(FirebaseFirestore.instance, modules).run();
      case Backend.sqflite:
        final sqflite = WorkScheduleSqfliteProvider(modules: modules);
        await sqflite.database;
        DatabaseRegistry.register(sqflite);
    }

    return DataLayer._(backend: selectedBackend);
  }
}
