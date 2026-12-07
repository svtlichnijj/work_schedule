import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/features/event/domain/validation/appointment_validator.dart';

import '../../support/event_builders.dart';

void main() {
  test('a valid appointment has no errors', () => expect(AppointmentValidator.validate(appointment()), isEmpty));

  test('every resource id is required', () {
    expect(AppointmentValidator.validate(appointment(employeeId: 0)), [AppointmentValidator.selectRequired]);
    expect(AppointmentValidator.validate(appointment(roomId: -1)), [AppointmentValidator.selectRequired]);
  });

  test('duration must be positive and not longer than the maximum', () {
    expect(
      AppointmentValidator.validate(appointment(duration: Duration.zero)),
      contains(AppointmentValidator.durationInvalid),
    );
    expect(AppointmentValidator.validate(appointment(duration: AppointmentValidator.maxDuration)), isEmpty);
    expect(
      AppointmentValidator.validate(
        appointment(duration: AppointmentValidator.maxDuration + const Duration(minutes: 1)),
      ),
      contains(AppointmentValidator.tooLong),
    );
  });

  test('notes length', () {
    expect(AppointmentValidator.validate(appointment(notes: 'x' * AppointmentValidator.notesMaxLength + 'x')), [
      AppointmentValidator.notesTooLong,
    ]);
  });
}
