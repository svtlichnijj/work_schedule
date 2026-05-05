import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:work_schedule/src/core/data/dtos/dtos.dart';
import 'package:work_schedule/src/core/data/dtos/employee_dto.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/mixins/soft_delete_firestore.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/work_schedule_firestore_collection.dart';
import 'package:work_schedule/src/core/data/schemas/employee_field_firebase.dart';
import 'package:work_schedule/src/core/data/schemas/specialty_field_firebase.dart';

class EmployeeCfsCollection extends WorkScheduleFirestoreCollection {
  static String get collectionName => 'employees';

  final CollectionReference<Map<String, dynamic>> _employeeCollection =
      FirebaseFirestore.instance.collection(collectionName);

  List<Map<String, dynamic>> _getEmployeesCollection() {
    return [
      {
        EmployeeFieldFirebase.id.key: 1,
        EmployeeFieldFirebase.name.key: 'Ann',
        EmployeeFieldFirebase.specialtyId.key: 1,
        SpecialtyFieldFirebase.alias: {
          SpecialtyFieldFirebase.id.key: 1,
          SpecialtyFieldFirebase.name.key: 'Beautician',
        }
      },
      {
        EmployeeFieldFirebase.id.key: 2,
        EmployeeFieldFirebase.name.key: 'Lisa',
        EmployeeFieldFirebase.specialtyId.key: 2,
        SpecialtyFieldFirebase.alias: {
          SpecialtyFieldFirebase.id.key: 2,
          SpecialtyFieldFirebase.name.key: 'Manicure',
        }
      },
      {
        EmployeeFieldFirebase.id.key: 3,
        EmployeeFieldFirebase.name.key: 'Sony',
        EmployeeFieldFirebase.specialtyId.key: 3,
        SpecialtyFieldFirebase.alias: {
          SpecialtyFieldFirebase.id.key: 3,
          SpecialtyFieldFirebase.name.key: 'Masseur',
        }
      },
      {
        EmployeeFieldFirebase.id.key: 4,
        EmployeeFieldFirebase.name.key: 'Ann2',
        EmployeeFieldFirebase.specialtyId.key: 3,
        SpecialtyFieldFirebase.alias: {
          SpecialtyFieldFirebase.id.key: 3,
          SpecialtyFieldFirebase.name.key: 'Masseur',
        }
      },
      {
        EmployeeFieldFirebase.id.key: 5,
        EmployeeFieldFirebase.name.key: 'Lisa2',
        EmployeeFieldFirebase.specialtyId.key: 1,
        SpecialtyFieldFirebase.alias: {
          SpecialtyFieldFirebase.id.key: 1,
          SpecialtyFieldFirebase.name.key: 'Beautician',
        }
      },
      {
        EmployeeFieldFirebase.id.key: 6,
        EmployeeFieldFirebase.name.key: 'Sony2',
        EmployeeFieldFirebase.specialtyId.key: 2,
        SpecialtyFieldFirebase.alias: {
          SpecialtyFieldFirebase.id.key: 2,
          SpecialtyFieldFirebase.name.key: 'Manicure',
        }
      },
      {
        EmployeeFieldFirebase.id.key: 7,
        EmployeeFieldFirebase.name.key: 'Ann3',
        EmployeeFieldFirebase.specialtyId.key: 2,
        SpecialtyFieldFirebase.alias: {
          SpecialtyFieldFirebase.id.key: 2,
          SpecialtyFieldFirebase.name.key: 'Manicure',
        }
      },
      {
        EmployeeFieldFirebase.id.key: 8,
        EmployeeFieldFirebase.name.key: 'Lisa3',
        EmployeeFieldFirebase.specialtyId.key: 3,
        SpecialtyFieldFirebase.alias: {
          SpecialtyFieldFirebase.id.key: 3,
          SpecialtyFieldFirebase.name.key: 'Masseur',
        }
      },
      {
        EmployeeFieldFirebase.id.key: 9,
        EmployeeFieldFirebase.name.key: 'Sony3',
        EmployeeFieldFirebase.specialtyId.key: 1,
        SpecialtyFieldFirebase.alias: {
          SpecialtyFieldFirebase.id.key: 1,
          SpecialtyFieldFirebase.name.key: 'Beautician',
        }
      }
    ];
  }

  Future<void> fillEmployees() async {
    final QuerySnapshot<Map<String, dynamic>> query = await _employeeCollection.get();

    if (query.docs.isEmpty) {
      Set<EmployeeDto> employees = {};
      _getEmployeesCollection().forEach((Map<String, dynamic> employeeMap) {
        employees.add(EmployeeDto.fromNoSqlWithSpecialty(employeeMap));
      });

      await insertBatchEmployees(employees);
    }
  }

  Future<int> insertEmployee(EmployeeDto employee) async {
    await _employeeCollection
        .doc(toSnakeCase(employee.name))
        .set(mergeDefaultDeleteAtColumn(employee.toNoSqlWithSpecialty()))
        .onError((e, _) => throw ('Error inserting Employee document: ${e.toString()}'));

    List<EmployeeDto> employees =
        await getStreamOfEmployees(name: employee.name, specialtyId: employee.specialtyId, limitIn: 1)
            .firstWhere((employees) => employees.isNotEmpty && employees.last.id > Dtos.idForCreating);

    return employees.last.id;
  }

  Future<void> insertBatchEmployees(Set<EmployeeDto> employees) async {
    final batch = FirebaseFirestore.instance.batch();

    for (EmployeeDto employee in employees) {
      DocumentReference employeeRef = _employeeCollection.doc(toSnakeCase(employee.name));
      batch.set(employeeRef, mergeDefaultDeleteAtColumn(employee.toNoSqlWithSpecialty()));
    }

    batch.commit().then((_) {});
  }

  Query<Map<String, dynamic>> prepareEmployeeCollectionQuery({
    String? name,
    bool withDeleted = false,
    int? specialtyId,
    int? limitIn = 100,
    String? orderByIn = 'id DESC',
  }) {
    Query<Map<String, dynamic>> employeeCollection = _employeeCollection;

    if (name != '') {
      employeeCollection = employeeCollection.where(EmployeeFieldFirebase.name.key, isEqualTo: name);
    }

    if (withDeleted == false) {
      employeeCollection = onWhereNotDeleted(employeeCollection);
    }

    if (specialtyId != null && specialtyId > 0) {
      employeeCollection = employeeCollection.where(SpecialtyFieldFirebase.id.withAlias, isEqualTo: specialtyId);
    }

    if (limitIn != null) {
      employeeCollection = employeeCollection.limit(limitIn);
    }

    if (orderByIn != null) {
      List<String> orderByValues = orderByIn.split(' ');
      employeeCollection =
          employeeCollection.orderBy(orderByValues[0], descending: orderByValues[1].toUpperCase() == 'DESC');
    }

    return employeeCollection;
  }

  Future<List<EmployeeDto>> getEmployees({
    String? name,
    bool withDeleted = false,
    int? limitIn = 100,
    String? orderByIn = 'id DESC',
  }) async {
    Query<Map<String, dynamic>> employeeCollection =
        prepareEmployeeCollectionQuery(name: name, withDeleted: withDeleted, limitIn: limitIn, orderByIn: orderByIn);

    return await employeeCollection.get().then((QuerySnapshot<Map<String, dynamic>> employeeSnapshot) =>
        employeeSnapshot.docs
            .map((QueryDocumentSnapshot<Map<String, dynamic>> employeeDocumentSnapshot) =>
                EmployeeDto.fromNoSqlWithSpecialty(employeeDocumentSnapshot.data()))
            .toList());
  }

  Stream<List<EmployeeDto>> getStreamOfEmployees({
    String? name,
    int? specialtyId,
    int? limitIn = 100,
    String? orderByIn = 'id DESC',
  }) async* {
    Query<Map<String, dynamic>> employeeStreamCollection =
        prepareEmployeeCollectionQuery(name: name, specialtyId: specialtyId, limitIn: limitIn, orderByIn: orderByIn);

    Stream<QuerySnapshot<Map<String, dynamic>>> employeeSnapshots = employeeStreamCollection.snapshots();

    yield* employeeSnapshots.map((QuerySnapshot<Map<String, dynamic>> employeeSnapshot) => employeeSnapshot.docs
        .map((QueryDocumentSnapshot<Map<String, dynamic>> employeeDocumentSnapshot) =>
            EmployeeDto.fromNoSqlWithSpecialty(employeeDocumentSnapshot.data()))
        .toList());
  }

  Future<EmployeeDto> getEmployee(int employeeId) async {
    Query<Map<String, dynamic>> employeeCollection = prepareEmployeeCollectionQuery(limitIn: 1, orderByIn: null);
    employeeCollection = employeeCollection.where('id', isEqualTo: employeeId);

    return await employeeCollection.get().then((QuerySnapshot<Map<String, dynamic>> employeeSnapshot) =>
        employeeSnapshot.docs
            .map((QueryDocumentSnapshot<Map<String, dynamic>> employeeDocumentSnapshot) =>
                EmployeeDto.fromNoSqlWithSpecialty(employeeDocumentSnapshot.data()))
            .toList()
            .last);
  }

  Future<EmployeeDto> updateEmployee(EmployeeDto employee) async {
    final String docId = await _employeeCollection
        .where(EmployeeFieldFirebase.id.key, isEqualTo: employee.id)
        .get()
        .then((employeeSnapshot) => employeeSnapshot.docs.last.id);
    _employeeCollection
        .doc(docId)
        .update(employee.toNoSqlWithSpecialty())
        .onError((e, _) => throw ("Error update EmployeeDto document: $e"));

    return employee;
  }

  Future<void> softDeleteEmployee(int employeeId) async {
    final QuerySnapshot employeeSnapshot =
        await _employeeCollection.where(EmployeeFieldFirebase.id.key, isEqualTo: employeeId).limit(1).get();

    if (employeeSnapshot.docs.isNotEmpty) {
      _employeeCollection
          .doc(employeeSnapshot.docs.last.id)
          .update({SoftDeleteFirestoreMixin.columnDeletedAt: DateTime.now()}).onError(
              (e, _) => throw ('Error soft delete Employee document: $e'));
    }
  }

  Future<void> restoreEmployee(int employeeId) async {
    final QuerySnapshot employeeSnapshot =
        await _employeeCollection.where(EmployeeFieldFirebase.id.key, isEqualTo: employeeId).limit(1).get();

    if (employeeSnapshot.docs.isNotEmpty) {
      _employeeCollection
          .doc(employeeSnapshot.docs.last.id)
          .update({SoftDeleteFirestoreMixin.columnDeletedAt: null}).onError(
              (e, _) => throw ('Error restore Employee document: $e'));
    }
  }

  deleteEmployee(int employeeId) async {
    final QuerySnapshot employeeSnapshot =
        await _employeeCollection.where(EmployeeFieldFirebase.id.key, isEqualTo: employeeId).limit(1).get();

    if (employeeSnapshot.docs.isNotEmpty) {
      _employeeCollection
          .doc(employeeSnapshot.docs.last.id)
          .delete()
          .onError((e, _) => throw ('Error delete Employee document: $e'));
    }
  }
}
