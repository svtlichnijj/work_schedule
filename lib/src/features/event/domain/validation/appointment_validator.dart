import 'package:work_schedule/src/core/domain/validation/validation_exception.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';

abstract final class AppointmentValidator {
  static const Duration maxDuration = Duration(hours: 12);
  static const int notesMaxLength = 500;

  static const String selectRequired = 'Select a value';
  static const String durationInvalid = 'Duration must be positive';
  static String tooLong = 'Appointment is too long (max ${maxDuration.inHours} h)';
  static const String notesTooLong = 'Notes are too long (max $notesMaxLength)';

  static const String employeeBusy = 'Employee is busy at this time';
  static const String roomBusy = 'Room is occupied at this time';
  static const String clientBusy = 'Client has another appointment at this time';

  static const String saveFailed = 'Could not save the appointment';
  static const String statusFailed = 'Could not change the appointment status';
  static const String deleteFailed = 'Could not delete the appointment';
  static const String restoreFailed = 'Could not restore the appointment';

  static String? requiredId(int? value) => (value == null || value <= 0) ? selectRequired : null;

  static String? duration(Duration d) {
    if (d <= Duration.zero) return durationInvalid;
    if (d > maxDuration) return tooLong;
    return null;
  }

  static String? notes(String? value) => (value ?? '').length > notesMaxLength ? notesTooLong : null;

  static List<String> validate(Appointment a) => [
    requiredId(a.employeeId),
    requiredId(a.serviceId),
    requiredId(a.clientId),
    requiredId(a.roomId),
    duration(a.duration),
    notes(a.notes),
  ].nonNulls.toSet().toList();

  static String describe(Object error, {required String fallback}) =>
      error is ValidationException ? error.toString() : '$fallback: $error';
}
