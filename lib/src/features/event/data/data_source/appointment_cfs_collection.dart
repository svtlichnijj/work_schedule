import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/firestore_id_generator.dart';
import 'package:work_schedule/src/features/event/data/schemas/appointment_schema.dart';
import 'package:work_schedule/src/features/event/data/schemas/appointment_field_firebase.dart';

class AppointmentCfsCollection {
  final FirestoreIdGenerator _ids;
  final FirebaseFirestore _firestore;

  AppointmentCfsCollection({required FirestoreIdGenerator ids, FirebaseFirestore? firestore})
    : _ids = ids,
      _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _appointments =>
      _firestore.collection(AppointmentSchema.collectionName);

  Future<List<Map<String, dynamic>>> fetchStartingBetween(int fromMs, int toMs) async {
    final snapshot = await _appointments
        .where(AppointmentFieldFirestore.startMs.key, isGreaterThanOrEqualTo: fromMs)
        .where(AppointmentFieldFirestore.startMs.key, isLessThan: toMs)
        .orderBy(AppointmentFieldFirestore.startMs.key)
        .get();
    return snapshot.docs.map((d) => d.data()).toList();
  }

  Future<Map<String, dynamic>> fetchById(int id) async {
    final doc = await _appointments.doc('$id').get();
    final data = doc.data();

    if (!doc.exists || data == null) {
      throw StateError('Appointment with id=$id not found');
    }

    return data;
  }

  Future<int> insert(Map<String, dynamic> data) async {
    final id = await _ids.next(AppointmentSchema.collectionName);
    await _appointments.doc('$id').set({
      ...data,
      AppointmentFieldFirestore.id.key: id,
      AppointmentFieldFirestore.deletedAt.key: null,
    });
    return id;
  }

  Future<void> update(int id, Map<String, dynamic> data) {
    return _appointments.doc('$id').set({...data, AppointmentFieldFirestore.id.key: id}, SetOptions(merge: true));
  }

  Future<void> softDelete(int id) {
    return _appointments.doc('$id').update({
      AppointmentFieldFirestore.deletedAt.key: DateTime.now().millisecondsSinceEpoch,
    });
  }

  Future<void> restore(int id) {
    return _appointments.doc('$id').update({AppointmentFieldFirestore.deletedAt.key: null});
  }

  Future<void> delete(int id) => _appointments.doc('$id').delete();
}
