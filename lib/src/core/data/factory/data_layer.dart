import 'package:firebase_core/firebase_core.dart';
import 'package:work_schedule/src/core/constants/enums/backend.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/work_schedule_firestore_collection.dart';
import 'package:work_schedule/src/core/data/providers/firebase/firebase_options.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/database_registry.dart';
import 'package:work_schedule/src/core/data/providers/sqflite/work_schedule_sqflite_provider.dart';

class DataLayer {
  final Backend backend;

  const DataLayer._({required this.backend});

  static Future<DataLayer> init({Backend? backend}) async {
    final selectedBackend = backend ?? BackendX.parse(const String.fromEnvironment('BACKEND', defaultValue: 'sqflite'));

    switch (selectedBackend) {
      case Backend.firestore:
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        );
        await WorkScheduleFirestoreCollection().seed();

        return DataLayer._(backend: selectedBackend);
      case Backend.sqflite:
        final sqflite = WorkScheduleSqfliteProvider();
        await sqflite.database;
        DatabaseRegistry.register(sqflite);

        return DataLayer._(backend: selectedBackend);
    }
  }
}
