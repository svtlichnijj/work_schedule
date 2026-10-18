import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:work_schedule/src/core/data/bootstrap/data_module.dart';

class FirestoreMigrator {
  final FirebaseFirestore _firestore;
  final List<DataModule> _modules;

  const FirestoreMigrator(this._firestore, this._modules);

  Future<void> run() async {
    final meta = _firestore.collection('_schema_modules');

    for (final m in _modules) {
      if (m.firestoreMigrations.isEmpty) continue;

      final ref = meta.doc(m.uName);
      final applied = ((await ref.get()).data()?['version'] as int?) ?? 0;

      for (var v = applied; v < m.firestoreMigrations.length; v++) {
        await m.firestoreMigrations[v](_firestore);
        await ref.set({'version': v + 1});
      }
    }
  }
}
