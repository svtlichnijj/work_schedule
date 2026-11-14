import 'package:work_schedule/src/core/data/bootstrap/data_module.dart';
import 'package:work_schedule/src/core/data/providers/firebase/cloud_firestore/firestore_id_generator.dart';
import 'package:work_schedule/src/core/data/schemas/database_tables.dart';
import 'package:work_schedule/src/core/data/schemas/employee_field_sqflite.dart';
import 'package:work_schedule/src/core/data/schemas/service_field_sqflite.dart';
import 'package:work_schedule/src/features/event/data/schemas/appointment_field_firebase.dart';
import 'package:work_schedule/src/features/event/data/schemas/appointment_field_sqflite.dart';
import 'package:work_schedule/src/features/event/data/schemas/appointment_schema.dart';

typedef _SeedAppointment = ({
  int dayOffset,
  int hour,
  int minute,
  int minutes,
  int employeeId,
  int serviceId,
  int clientId,
  int roomId,
  String status,
  String? notes,
});

class AppointmentDataModule extends DataModule {
  const AppointmentDataModule();

  @override
  String get uName => 'appointment';

  static const List<_SeedAppointment> _seed = [
    // tomorrow
    (
      dayOffset: -1,
      hour: 16,
      minute: 0,
      minutes: 60,
      employeeId: 3,
      serviceId: 1,
      clientId: 2,
      roomId: 3,
      status: 'completed',
      notes: null,
    ),
    // today
    (
      dayOffset: 0,
      hour: 9,
      minute: 0,
      minutes: 60,
      employeeId: 1,
      serviceId: 1,
      clientId: 1,
      roomId: 1,
      status: 'confirmed',
      notes: null,
    ),
    (
      dayOffset: 0,
      hour: 9,
      minute: 30,
      minutes: 30,
      employeeId: 2,
      serviceId: 2,
      clientId: 3,
      roomId: 2,
      status: 'scheduled',
      notes: null,
    ),
    (
      dayOffset: 0,
      hour: 10,
      minute: 0,
      minutes: 30,
      employeeId: 1,
      serviceId: 2,
      clientId: 2,
      roomId: 1,
      status: 'scheduled',
      notes: null,
    ),
    (
      dayOffset: 0,
      hour: 11,
      minute: 0,
      minutes: 60,
      employeeId: 1,
      serviceId: 1,
      clientId: 3,
      roomId: 1,
      status: 'cancelled',
      notes: 'Cancelled by client',
    ),
    (
      dayOffset: 0,
      hour: 13,
      minute: 0,
      minutes: 180,
      employeeId: 3,
      serviceId: 3,
      clientId: 1,
      roomId: 3,
      status: 'scheduled',
      notes: null,
    ),
    (
      dayOffset: 0,
      hour: 14,
      minute: 0,
      minutes: 60,
      employeeId: 1,
      serviceId: 1,
      clientId: 2,
      roomId: 1,
      status: 'scheduled',
      notes: null,
    ),
    // yesterday
    (
      dayOffset: 1,
      hour: 10,
      minute: 0,
      minutes: 60,
      employeeId: 2,
      serviceId: 1,
      clientId: 2,
      roomId: 2,
      status: 'scheduled',
      notes: null,
    ),
    (
      dayOffset: 1,
      hour: 12,
      minute: 0,
      minutes: 30,
      employeeId: 2,
      serviceId: 2,
      clientId: 1,
      roomId: 2,
      status: 'scheduled',
      notes: null,
    ),
    (
      dayOffset: 1,
      hour: 15,
      minute: 0,
      minutes: 180,
      employeeId: 4,
      serviceId: 3,
      clientId: 3,
      roomId: 3,
      status: 'scheduled',
      notes: null,
    ),
    // day after tomorrow
    (
      dayOffset: 2,
      hour: 11,
      minute: 0,
      minutes: 60,
      employeeId: 1,
      serviceId: 1,
      clientId: 3,
      roomId: 1,
      status: 'scheduled',
      notes: null,
    ),
  ];

  static ({int startMs, int endMs}) _range(_SeedAppointment s, DateTime today) {
    final start = DateTime(today.year, today.month, today.day + s.dayOffset, s.hour, s.minute);
    final end = start.add(Duration(minutes: s.minutes));
    return (startMs: start.millisecondsSinceEpoch, endMs: end.millisecondsSinceEpoch);
  }

  @override
  List<SqfliteMigration> get sqfliteMigrations => [
    (db) => db.execute('''
          CREATE TABLE ${AppointmentSchema.tableName} (
            ${AppointmentFieldSqflite.id.key} INTEGER PRIMARY KEY AUTOINCREMENT,
            ${AppointmentFieldSqflite.employeeId.key} INTEGER NOT NULL,
            ${AppointmentFieldSqflite.serviceId.key} INTEGER NOT NULL,
            ${AppointmentFieldSqflite.clientId.key} INTEGER NOT NULL,
            ${AppointmentFieldSqflite.roomId.key} INTEGER NOT NULL,
            ${AppointmentFieldSqflite.startMs.key} INTEGER NOT NULL,
            ${AppointmentFieldSqflite.endMs.key} INTEGER NOT NULL,
            ${AppointmentFieldSqflite.status.key} TEXT NOT NULL DEFAULT 'scheduled',
            ${AppointmentFieldSqflite.notes.key} TEXT,
            ${AppointmentFieldSqflite.deletedAt.key} INTEGER,
            FOREIGN KEY (${AppointmentFieldSqflite.employeeId.key})
              REFERENCES ${DatabaseTables.employees} (${EmployeeFieldSqflite.id.key}),
            FOREIGN KEY (${AppointmentFieldSqflite.serviceId.key})
              REFERENCES ${DatabaseTables.services} (${ServiceFieldSqflite.id.key})
          )
        '''),

    (db) async {
      await db.execute(
        'CREATE INDEX idx_appointments_start ON ${AppointmentSchema.tableName} (${AppointmentFieldSqflite.startMs.key})',
      );
      await db.execute(
        'CREATE INDEX idx_appointments_employee_start ON ${AppointmentSchema.tableName} '
        '(${AppointmentFieldSqflite.employeeId.key}, ${AppointmentFieldSqflite.startMs.key})',
      );
    },

    (db) async {
      final today = DateTime.now();
      final batch = db.batch();

      for (final a in _seed) {
        final range = _range(a, today);
        batch.insert(AppointmentSchema.tableName, {
          AppointmentFieldSqflite.employeeId.key: a.employeeId,
          AppointmentFieldSqflite.serviceId.key: a.serviceId,
          AppointmentFieldSqflite.clientId.key: a.clientId,
          AppointmentFieldSqflite.roomId.key: a.roomId,
          AppointmentFieldSqflite.startMs.key: range.startMs,
          AppointmentFieldSqflite.endMs.key: range.endMs,
          AppointmentFieldSqflite.status.key: a.status,
          AppointmentFieldSqflite.notes.key: a.notes,
          AppointmentFieldSqflite.deletedAt.key: null,
        });
      }

      await batch.commit(noResult: true);
    },
  ];

  @override
  List<FirestoreMigration> get firestoreMigrations => [
    (fs) async {
      final today = DateTime.now();
      final batch = fs.batch();
      final appointments = fs.collection(AppointmentSchema.collectionName);

      var id = 0;
      for (final s in _seed) {
        id++;
        final range = _range(s, today);
        batch.set(appointments.doc('$id'), {
          AppointmentFieldFirestore.id.key: id,
          AppointmentFieldFirestore.employeeId.key: s.employeeId,
          AppointmentFieldFirestore.serviceId.key: s.serviceId,
          AppointmentFieldFirestore.clientId.key: s.clientId,
          AppointmentFieldFirestore.roomId.key: s.roomId,
          AppointmentFieldFirestore.startMs.key: range.startMs,
          AppointmentFieldFirestore.endMs.key: range.endMs,
          AppointmentFieldFirestore.status.key: s.status,
          AppointmentFieldFirestore.notes.key: s.notes,
          AppointmentFieldFirestore.deletedAt.key: null,
        });
      }

      FirestoreIdGenerator(fs).setLast(batch, AppointmentSchema.collectionName, id);
      await batch.commit();
    },
  ];
}
