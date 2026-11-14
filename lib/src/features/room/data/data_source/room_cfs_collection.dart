import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/firestore_id_generator.dart';
import 'package:work_schedule/src/features/room/data/schemas/room_schema.dart';
import 'package:work_schedule/src/features/room/data/schemas/room_field_firebase.dart';

class RoomCfsCollection {
  RoomCfsCollection({required FirestoreIdGenerator ids, FirebaseFirestore? firestore})
    : _ids = ids,
      _firestore = firestore ?? FirebaseFirestore.instance;

  final FirestoreIdGenerator _ids;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _rooms => _firestore.collection(RoomSchema.collectionName);

  Future<List<Map<String, dynamic>>> fetchAll({bool withOccupied = false, bool withDeleted = false}) async {
    Query<Map<String, dynamic>> query = _rooms;

    if (!withOccupied) {
      query = query.where(RoomFieldFirestore.isAvailable.key, isEqualTo: 1);
    }

    if (!withDeleted) {
      query = query.where(RoomFieldFirestore.deletedAt.key, isNull: true);
    }

    final snapshot = await query.orderBy(RoomFieldFirestore.name.key).get();
    return snapshot.docs.map((d) => d.data()).toList();
  }

  Stream<List<Map<String, dynamic>>> watchAll({bool withDeleted = false}) {
    Query<Map<String, dynamic>> query = _rooms;

    if (!withDeleted) {
      query = query.where(RoomFieldFirestore.deletedAt.key, isNull: true);
    }

    return query.orderBy(RoomFieldFirestore.name.key).snapshots().map((s) => s.docs.map((d) => d.data()).toList());
  }

  Future<Map<String, dynamic>> fetchById(int id) async {
    final doc = await _rooms.doc('$id').get();
    final data = doc.data();

    if (!doc.exists || data == null) {
      throw StateError('Room with id=$id not found');
    }

    return data;
  }

  Future<int> insert(Map<String, dynamic> data) async {
    final id = await _ids.next(RoomSchema.collectionName);
    await _rooms.doc('$id').set({...data, RoomFieldFirestore.id.key: id, RoomFieldFirestore.deletedAt.key: null});
    return id;
  }

  Future<void> update(int id, Map<String, dynamic> data) {
    return _rooms.doc('$id').set({...data, RoomFieldFirestore.id.key: id}, SetOptions(merge: true));
  }

  Future<void> softDelete(int id) {
    return _rooms.doc('$id').update({RoomFieldFirestore.deletedAt.key: DateTime.now().millisecondsSinceEpoch});
  }

  Future<void> restore(int id) {
    return _rooms.doc('$id').update({RoomFieldFirestore.deletedAt.key: null});
  }

  Future<void> delete(int id) => _rooms.doc('$id').delete();
}
