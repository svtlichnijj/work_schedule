import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreIdGenerator {
  final FirebaseFirestore _firestore;

  const FirestoreIdGenerator(this._firestore);

  static const String collectionName = '_counters';
  static const String _lastField = 'last';

  DocumentReference<Map<String, dynamic>> _ref(String name) => _firestore.collection(collectionName).doc(name);

  Future<int> next(String name) {
    return _firestore.runTransaction<int>((tx) async {
      final ref = _ref(name);
      final snap = await tx.get(ref);
      final next = ((snap.data()?[_lastField] as num?)?.toInt() ?? 0) + 1;
      tx.set(ref, {_lastField: next});
      return next;
    });
  }

  void setLast(WriteBatch batch, String name, int last) => batch.set(_ref(name), {_lastField: last});
}
