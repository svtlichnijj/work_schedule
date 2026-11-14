import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:work_schedule/src/features/event/application/appointment_lookup_providers.dart';
import 'package:work_schedule/src/features/event/application/event_providers.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment_status.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/appointment_filter_controller.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/calendar_controller.dart';

part 'appointments_controller.g.dart';

@riverpod
class AppointmentsController extends _$AppointmentsController {
  @override
  Future<List<Appointment>> build() {
    final range = ref.watch(visibleRangeProvider);
    final filter = ref.watch(appointmentFilterControllerProvider);

    return ref.watch(appointmentRepositoryProvider).find(range: range, filter: filter);
  }

  Future<void> save(Appointment appointment) async {
    await ref.read(saveAppointmentProvider)(appointment);
    await _reload();
  }

  Future<void> setStatus(Appointment appointment, AppointmentStatus status) =>
      save(appointment.copyWith(status: status));

  Future<void> remove(int id) async {
    await ref.read(appointmentRepositoryProvider).softDelete(id);
    await _reload();
  }

  Future<void> restore(int id) async {
    await ref.read(appointmentRepositoryProvider).restore(id);
    await _reload();
  }

  Future<void> refresh() async {
    ref.invalidate(appointmentLookupsProvider);
    ref.invalidateSelf();
    try {
      await future;
    } catch (_) {}
  }

  Future<void> _reload() async {
    ref.invalidateSelf();
    await future;
  }
}
