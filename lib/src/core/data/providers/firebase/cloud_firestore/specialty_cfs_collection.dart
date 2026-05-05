import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:work_schedule/src/core/data/dtos/dtos.dart';
import 'package:work_schedule/src/core/data/dtos/specialty_dto.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/mixins/soft_delete_firestore.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/work_schedule_firestore_collection.dart';
import 'package:work_schedule/src/core/data/schemas/specialty_field_firebase.dart';

class SpecialtyCfsCollection extends WorkScheduleFirestoreCollection {
  static String get collectionName => 'specialties';

  final CollectionReference<Map<String, dynamic>> _specialtyCollection =
      FirebaseFirestore.instance.collection(collectionName);

  final StreamController<List<SpecialtyDto>> _streamController = StreamController.broadcast();
  StreamSubscription? _firestoreSubscription;

  List<Map<String, dynamic>> _getSpecialtiesCollection() {
    return [
      {SpecialtyFieldFirebase.id.key: 1, SpecialtyFieldFirebase.name.key: 'Beautician'},
      {SpecialtyFieldFirebase.id.key: 2, SpecialtyFieldFirebase.name.key: 'Manicure'},
      {SpecialtyFieldFirebase.id.key: 3, SpecialtyFieldFirebase.name.key: 'Masseur'},
    ];
  }

  Future<void> fillSpecialties() async {
    final QuerySnapshot<Map<String, dynamic>> query = await _specialtyCollection.get();

    if (query.docs.isEmpty) {
      Set<SpecialtyDto> specialties = {};
      _getSpecialtiesCollection().forEach((Map<String, dynamic> employeeMap) {
        specialties.add(SpecialtyDto.fromMap(employeeMap));
      });

      await insertBatchSpecialties(specialties);
    }
  }

  Future<int> insertSpecialty(SpecialtyDto specialty) async {
    String specialtyKey = toSnakeCase(specialty.name);
    _specialtyCollection
        .doc(specialtyKey)
        .set(mergeDefaultDeleteAtColumn(specialty.toMap()))
        .onError((e, _) => throw ('Error inserting Specialty document: ${e.toString()}'));
    int specialtyId = Dtos.idForCreating;

    while (specialtyId == Dtos.idForCreating) {
      await Future.delayed(const Duration(seconds: 3));
      specialtyId = await _specialtyCollection.doc(specialtyKey).get().then(
          (DocumentSnapshot<Map<String, dynamic>> specialtySnapshot) =>
              SpecialtyDto.fromMap(specialtySnapshot.data() ?? specialty.toMap()).id);
    }

    return specialtyId;
  }

  Future<void> insertBatchSpecialties(Set<SpecialtyDto> specialties) async {
    final batch = FirebaseFirestore.instance.batch();

    for (SpecialtyDto specialty in specialties) {
      DocumentReference specialtyRef = _specialtyCollection.doc(toSnakeCase(specialty.name));
      batch.set(specialtyRef, mergeDefaultDeleteAtColumn(specialty.toMap()));
    }

    batch.commit().then((_) {});
  }

  Query<Map<String, dynamic>> prepareSpecialtyCollectionQuery({
    String? name,
    bool withDeleted = false,
    int? limitIn = 100,
    String? orderByIn = 'id DESC',
  }) {
    Query<Map<String, dynamic>> specialtyCollection = _specialtyCollection;

    if (name != null) {
      specialtyCollection = specialtyCollection.where('name', isEqualTo: name);
    }

    if (withDeleted == false) {
      specialtyCollection = onWhereNotDeleted(specialtyCollection);
    }

    if (limitIn != null) {
      specialtyCollection = specialtyCollection.limit(limitIn);
    }

    if (orderByIn != null) {
      List<String> orderByValues = orderByIn.split(' ');
      specialtyCollection =
          specialtyCollection.orderBy(orderByValues[0], descending: orderByValues[1].toUpperCase() == 'DESC');
    }

    return specialtyCollection;
  }

  Future<List<SpecialtyDto>> getSpecialties({
    String? name,
    bool withDeleted = false,
    int? limitIn = 100,
    String? orderByIn = 'id DESC',
  }) async {
    Query<Map<String, dynamic>> specialtyCollection =
        prepareSpecialtyCollectionQuery(name: name, withDeleted: withDeleted, limitIn: limitIn, orderByIn: orderByIn);

    return await specialtyCollection.get().then((QuerySnapshot<Map<String, dynamic>> specialtySnapshot) =>
        specialtySnapshot
            .docs
            .map((QueryDocumentSnapshot<Map<String, dynamic>> specialtyDocumentSnapshot) =>
                SpecialtyDto.fromMap(specialtyDocumentSnapshot.data()))
            .toList());
  }

  Stream<List<SpecialtyDto>> getStreamOfSpecialties({
    String? name,
    bool withDeleted = false,
    int? limitIn = 100,
    String? orderByIn = 'id DESC',
  }) {
    _firestoreSubscription?.cancel();
    Query<Map<String, dynamic>> specialtyStreamCollection = prepareSpecialtyCollectionQuery(
      name: name,
      withDeleted: withDeleted,
      limitIn: limitIn,
      orderByIn: orderByIn,
    );

    _firestoreSubscription = specialtyStreamCollection.snapshots().listen((specialtySnapshot) {
      final dtos = specialtySnapshot.docs
          .map((QueryDocumentSnapshot<Map<String, dynamic>> specialtyDocumentSnapshot) =>
              SpecialtyDto.fromMap(specialtyDocumentSnapshot.data()))
          .toList();
      if (!_streamController.isClosed) {
        _streamController.add(dtos);
      }
    });

    forceRefresh(name: name, withDeleted: withDeleted);

    return _streamController.stream;
  }

  Future<void> forceRefresh({String? name, bool withDeleted = false}) async {
    try {
      final dtos = await getSpecialties(name: name, withDeleted: withDeleted);
      if (!_streamController.isClosed) {
        _streamController.add(dtos);
      }
    } catch (e) {
      if (!_streamController.isClosed) {
        _streamController.addError(e);
      }
    }
  }

  Future<SpecialtyDto> getSpecialty(int specialtyId) async {
    Query<Map<String, dynamic>> specialtyCollection = prepareSpecialtyCollectionQuery(limitIn: 1, orderByIn: null);
    specialtyCollection = specialtyCollection.where('id', isEqualTo: specialtyId);

    return await specialtyCollection.get().then((QuerySnapshot<Map<String, dynamic>> specialtySnapshot) =>
        specialtySnapshot
            .docs
            .map((QueryDocumentSnapshot<Map<String, dynamic>> specialtyDocumentSnapshot) =>
                SpecialtyDto.fromMap(specialtyDocumentSnapshot.data()))
            .toList()
            .last);
  }

  Future<SpecialtyDto> updateSpecialty(SpecialtyDto specialty) async {
    final String docId = await _specialtyCollection
        .where(SpecialtyFieldFirebase.id.key, isEqualTo: specialty.id)
        .get()
        .then((specialtySnapshot) => specialtySnapshot.docs.last.id);
    _specialtyCollection.doc(docId).update(specialty.toMap());

    return specialty;
  }

  Future<void> softDeleteSpecialty(int specialtyId) async {
    final QuerySnapshot specialtySnapshot =
        await _specialtyCollection.where(SpecialtyFieldFirebase.id.key, isEqualTo: specialtyId).limit(1).get();

    if (specialtySnapshot.docs.isNotEmpty) {
      _specialtyCollection
          .doc(toSnakeCase(specialtySnapshot.docs.last.id))
          .update({SoftDeleteFirestoreMixin.columnDeletedAt: Timestamp.now()});
    }
  }

  Future<void> restoreSpecialty(int specialtyId) async {
    final QuerySnapshot specialtySnapshot =
        await _specialtyCollection.where(SpecialtyFieldFirebase.id.key, isEqualTo: specialtyId).limit(1).get();

    if (specialtySnapshot.docs.isNotEmpty) {
      _specialtyCollection
          .doc(toSnakeCase(specialtySnapshot.docs.last.id))
          .update({SoftDeleteFirestoreMixin.columnDeletedAt: null});
    }
  }

  Future<void> deleteSpecialty(int specialtyId) async {
    final QuerySnapshot specialtySnapshot =
        await _specialtyCollection.where(SpecialtyFieldFirebase.id.key, isEqualTo: specialtyId).limit(1).get();

    if (specialtySnapshot.docs.isNotEmpty) {
      _specialtyCollection.doc(toSnakeCase(specialtySnapshot.docs.last.id)).delete();
    }
  }

  void dispose() {
    _firestoreSubscription?.cancel();
    _streamController.close();
  }
}
