import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:work_schedule/src/core/data/dtos/dtos.dart';
import 'package:work_schedule/src/core/data/dtos/service_dto.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/mixins/soft_delete_firestore.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/work_schedule_firestore_collection.dart';
import 'package:work_schedule/src/core/data/schemas/service_field_firebase.dart';

class ServiceCfsCollection extends WorkScheduleFirestoreCollection {
  static String get collectionName => 'services';

  final CollectionReference<Map<String, dynamic>> _serviceCollection =
      FirebaseFirestore.instance.collection(collectionName);

  List<Map<String, dynamic>> _getServicesCollection() {
    return [
      {
        ServiceFieldFirebase.id.key: 1,
        ServiceFieldFirebase.name.key: 'Hour',
        ServiceFieldFirebase.duration.key: 3600,
      },
      {
        ServiceFieldFirebase.id.key: 2,
        ServiceFieldFirebase.name.key: 'Half-hour',
        ServiceFieldFirebase.duration.key: 1800,
      },
      {
        ServiceFieldFirebase.id.key: 3,
        ServiceFieldFirebase.name.key: 'Three-hour',
        ServiceFieldFirebase.duration.key: 10800,
      },
    ];
  }

  Future<void> fillServices() async {
    final QuerySnapshot<Map<String, dynamic>> query = await _serviceCollection.get();

    if (query.docs.isEmpty) {
      Set<ServiceDto> services = {};
      _getServicesCollection().forEach((Map<String, dynamic> employeeMap) {
        services.add(ServiceDto.fromMap(employeeMap));
      });

      await insertBatchServices(services);
    }
  }

  Future<int> insertService(ServiceDto service) async {
    String serviceKey = toSnakeCase(service.name);
    _serviceCollection
        .doc(serviceKey)
        .set(mergeDefaultDeleteAtColumn(service.toMap()))
        .onError((e, _) => throw ('Error on inserting Service document: ${e.toString()}'));
    int serviceId = Dtos.idForCreating;

    while (serviceId == Dtos.idForCreating) {
      await Future.delayed(const Duration(seconds: 3));
      serviceId = await _serviceCollection.doc(serviceKey).get().then(
          (DocumentSnapshot<Map<String, dynamic>> serviceSnapshot) =>
              ServiceDto.fromMap(serviceSnapshot.data() ?? service.toMap()).id);
    }

    return serviceId;
  }

  Future<void> insertBatchServices(Set<ServiceDto> services) async {
    final batch = FirebaseFirestore.instance.batch();

    for (ServiceDto service in services) {
      DocumentReference serviceRef = _serviceCollection.doc(toSnakeCase(service.name));
      batch.set(serviceRef, mergeDefaultDeleteAtColumn(service.toMap()));
    }

    batch.commit().then((_) {});
  }

  Query<Map<String, dynamic>> prepareServiceCollectionQuery({
    String? name,
    bool withDeleted = false,
    int? limitIn = 100,
    String? orderByIn = 'id DESC',
  }) {
    Query<Map<String, dynamic>> serviceStreamCollection = _serviceCollection;

    if (name != null) {
      serviceStreamCollection = serviceStreamCollection.where('name', isEqualTo: name);
    }

    if (withDeleted == false) {
      serviceStreamCollection = onWhereNotDeleted(serviceStreamCollection);
    }

    if (limitIn != null) {
      serviceStreamCollection = serviceStreamCollection.limit(limitIn);
    }

    if (orderByIn != null) {
      List<String> orderByValues = orderByIn.split(' ');
      serviceStreamCollection =
          serviceStreamCollection.orderBy(orderByValues[0], descending: orderByValues[1].toUpperCase() == 'DESC');
    }

    return serviceStreamCollection;
  }

  Future<List<ServiceDto>> getServices({
    String? name,
    bool withDeleted = false,
    int? limitIn = 100,
    String? orderByIn = 'id DESC',
  }) async {
    Query<Map<String, dynamic>> serviceStreamCollection =
        prepareServiceCollectionQuery(name: name, withDeleted: withDeleted, limitIn: limitIn, orderByIn: orderByIn);

    return await serviceStreamCollection.get().then((QuerySnapshot<Map<String, dynamic>> serviceSnapshot) =>
        serviceSnapshot
            .docs
            .map((QueryDocumentSnapshot<Map<String, dynamic>> serviceDocumentSnapshot) =>
                ServiceDto.fromMap(serviceDocumentSnapshot.data()))
            .toList());
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getStreamOfSnapshots({
    String? name,
    bool withDeleted = false,
    int? limitIn = 100,
    String? orderByIn = 'id DESC',
  }) async* {
    Query<Map<String, dynamic>> serviceStreamCollection = prepareServiceCollectionQuery(
      name: name,
      withDeleted: withDeleted,
      limitIn: limitIn,
      orderByIn: orderByIn,
    );

    yield* serviceStreamCollection.snapshots();
  }

  Stream<List<ServiceDto>> getStreamOfServices({
    String? name,
    bool withDeleted = false,
    int? limitIn = 100,
    String? orderByIn = 'id DESC',
  }) async* {
    Query<Map<String, dynamic>> serviceStreamCollection = prepareServiceCollectionQuery(
      name: name,
      withDeleted: withDeleted,
      limitIn: limitIn,
      orderByIn: orderByIn,
    );

    Stream<QuerySnapshot<Map<String, dynamic>>> serviceSnapshots = serviceStreamCollection.snapshots();

    yield* serviceSnapshots.map((QuerySnapshot<Map<String, dynamic>> serviceSnapshot) => serviceSnapshot.docs
        .map((QueryDocumentSnapshot<Map<String, dynamic>> serviceDocumentSnapshot) =>
            ServiceDto.fromMap(serviceDocumentSnapshot.data()))
        .toList());
  }

  Future<ServiceDto> updateService(ServiceDto service) async {
    final String docId = await _serviceCollection
        .where(ServiceFieldFirebase.id.key, isEqualTo: service.id)
        .get()
        .then((serviceSnapshot) => serviceSnapshot.docs.last.id);
    _serviceCollection.doc(docId).update(service.toMap());

    return service;
  }

  Future<void> softDeleteService(int serviceId) async {
    final QuerySnapshot serviceSnapshot =
        await _serviceCollection.where(ServiceFieldFirebase.id.key, isEqualTo: serviceId).limit(1).get();

    if (serviceSnapshot.docs.isNotEmpty) {
      _serviceCollection
          .doc(toSnakeCase(serviceSnapshot.docs.last.id))
          .update({SoftDeleteFirestoreMixin.columnDeletedAt: FieldValue.serverTimestamp()});
    }
  }

  Future<void> softRestoreService(int serviceId) async {
    final QuerySnapshot serviceSnapshot =
        await _serviceCollection.where(ServiceFieldFirebase.id.key, isEqualTo: serviceId).limit(1).get();

    if (serviceSnapshot.docs.isNotEmpty) {
      _serviceCollection
          .doc(toSnakeCase(serviceSnapshot.docs.last.id))
          .update({SoftDeleteFirestoreMixin.columnDeletedAt: null});
    }
  }

  Future<void> deleteService(int serviceId) async {
    final QuerySnapshot serviceSnapshot =
        await _serviceCollection.where(ServiceFieldFirebase.id.key, isEqualTo: serviceId).limit(1).get();

    if (serviceSnapshot.docs.isNotEmpty) {
      _serviceCollection.doc(toSnakeCase(serviceSnapshot.docs.last.id)).delete();
    }
  }
}
