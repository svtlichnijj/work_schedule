import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:work_schedule/src/bridge/riverpod/core_providers.dart';
import 'package:work_schedule/src/core/data/factory/enums/backend.dart';
import 'package:work_schedule/src/features/event/data/data_source/appointment_cfs_collection.dart';
import 'package:work_schedule/src/features/event/data/data_source/appointment_firestore_data_source.dart';
import 'package:work_schedule/src/features/event/data/data_source/appointment_sqflite_data_source.dart';
import 'package:work_schedule/src/features/event/data/mappers/appointment_direct_mapper.dart';
import 'package:work_schedule/src/features/event/data/mappers/appointment_mapper.dart';
import 'package:work_schedule/src/features/event/data/repository_impl/appointment_repository_impl.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';
import 'package:work_schedule/src/features/event/domain/repositories/appointment_repository.dart';
import 'package:work_schedule/src/features/event/domain/usecases/save_appointment.dart';

part 'event_providers.g.dart';

@Riverpod(keepAlive: true)
AppointmentRepository appointmentRepository(Ref ref) {
  const AppointmentMapper mapper = AppointmentDirectMapper();

  return switch (ref.watch(backendProvider)) {
    Backend.sqflite => AppointmentRepositoryImpl(
      AppointmentSqfliteDataSource(ref.watch(sqliteConnectionProvider)),
      mapper,
    ),
    Backend.firestore => AppointmentRepositoryImpl(
      AppointmentFirestoreDataSource(AppointmentCfsCollection(ids: ref.watch(firestoreIdGeneratorProvider))),
      mapper,
    ),
  };
}

@Riverpod(keepAlive: true)
SaveAppointment saveAppointment(Ref ref) => SaveAppointment(ref.watch(appointmentRepositoryProvider));

@riverpod
Future<Appointment> appointmentById(Ref ref, int id) => ref.watch(appointmentRepositoryProvider).getById(id);
