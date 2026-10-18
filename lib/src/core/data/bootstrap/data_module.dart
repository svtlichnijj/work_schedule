import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sqflite/sqflite.dart';

typedef SqfliteMigration = Future<void> Function(DatabaseExecutor db);
typedef FirestoreMigration = Future<void> Function(FirebaseFirestore firestore);

abstract class DataModule {
  const DataModule();

  String get uName;

  List<SqfliteMigration> get sqfliteMigrations => const [];
  List<FirestoreMigration> get firestoreMigrations => const [];
}
