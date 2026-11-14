import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/firestore_id_generator.dart';
import 'package:work_schedule/src/features/client/data/schemas/client_schema.dart';
import 'package:work_schedule/src/features/client/data/schemas/client_field_firebase.dart';

class ClientCfsCollection {
  final FirestoreIdGenerator _ids;
  final FirebaseFirestore _firestore;

  ClientCfsCollection({required FirestoreIdGenerator ids, FirebaseFirestore? firestore})
    : _ids = ids,
      _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _clients => _firestore.collection(ClientSchema.collectionName);

  Future<List<Map<String, dynamic>>> fetchAll({bool onlyActive = true, bool withDeleted = false}) async {
    Query<Map<String, dynamic>> query = _clients;

    if (onlyActive) {
      query = query.where(ClientFieldFirestore.isActive.key, isEqualTo: 1);
    }

    if (!withDeleted) {
      query = query.where(ClientFieldFirestore.deletedAt.key, isNull: true);
    }

    final snapshot = await query.orderBy(ClientFieldFirestore.name.key).get();
    return snapshot.docs.map((d) => d.data()).toList();
  }

  Stream<List<Map<String, dynamic>>> watchAll({bool withDeleted = false}) {
    Query<Map<String, dynamic>> query = _clients;

    if (!withDeleted) {
      query = query.where(ClientFieldFirestore.deletedAt.key, isNull: true);
    }

    return query.orderBy(ClientFieldFirestore.name.key).snapshots().map((s) => s.docs.map((d) => d.data()).toList());
  }

  Future<Map<String, dynamic>> fetchById(int id) async {
    final doc = await _clients.doc('$id').get();
    final data = doc.data();

    if (!doc.exists || data == null) {
      throw StateError('Client with id=$id not found');
    }

    return data;
  }

  Future<int> insert(Map<String, dynamic> data) async {
    final id = await _ids.next(ClientSchema.collectionName);
    await _clients.doc('$id').set({...data, ClientFieldFirestore.id.key: id, ClientFieldFirestore.deletedAt.key: null});
    return id;
  }

  Future<void> update(int id, Map<String, dynamic> data) {
    return _clients.doc('$id').set({...data, ClientFieldFirestore.id.key: id}, SetOptions(merge: true));
  }

  Future<void> softDelete(int id) {
    return _clients.doc('$id').update({ClientFieldFirestore.deletedAt.key: DateTime.now().millisecondsSinceEpoch});
  }

  Future<void> restore(int id) {
    return _clients.doc('$id').update({ClientFieldFirestore.deletedAt.key: null});
  }

  Future<void> delete(int id) => _clients.doc('$id').delete();
}
