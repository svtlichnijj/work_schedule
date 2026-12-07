import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/features/event/domain/rules/resource_free_rules.dart';
import 'package:work_schedule/src/features/event/domain/validation/appointment_validator.dart';

import '../../support/event_builders.dart';

void main() {
  final candidate = appointment(id: 10, start: t(10, 30));

  group('EmployeeFreeRule', () {
    const rule = EmployeeFreeRule();

    test('busy: same employee, overlapping time', () {
      expect(rule.check(candidate, [appointment(id: 1, start: t(10))]), AppointmentValidator.employeeBusy);
    });

    test('free: another employee', () {
      expect(rule.check(candidate, [appointment(id: 1, start: t(10), employeeId: 2)]), isNull);
    });

    test('free: same employee, adjacent time', () {
      expect(rule.check(candidate, [appointment(id: 1, start: t(9, 30))]), isNull);
    });
  });

  test('RoomFreeRule', () {
    const rule = RoomFreeRule();

    expect(rule.check(candidate, [appointment(id: 1, start: t(10))]), AppointmentValidator.roomBusy);
    expect(rule.check(candidate, [appointment(id: 1, start: t(10), roomId: 2)]), isNull);
  });

  test('ClientFreeRule', () {
    const rule = ClientFreeRule();

    expect(rule.check(candidate, [appointment(id: 1, start: t(10))]), AppointmentValidator.clientBusy);
    expect(rule.check(candidate, [appointment(id: 1, start: t(10), clientId: 2)]), isNull);
  });
}
