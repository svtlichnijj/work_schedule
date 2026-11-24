import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/appointments_controller.dart';

part 'appointment_form_controller.g.dart';

@riverpod
class AppointmentFormController extends _$AppointmentFormController {
  @override
  FutureOr<void> build() {}

  Future<bool> submit(Appointment appointment) async {
    state = const AsyncLoading();

    final result = await AsyncValue.guard(() => ref.read(appointmentsControllerProvider.notifier).save(appointment));

    if (!ref.mounted) return false;

    state = result;

    return !result.hasError;
  }
}
