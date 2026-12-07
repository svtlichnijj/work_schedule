import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/core/domain/validation/validation_exception.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment_status.dart';
import 'package:work_schedule/src/features/event/domain/rules/resource_free_rules.dart';
import 'package:work_schedule/src/features/event/domain/usecases/save_appointment.dart';
import 'package:work_schedule/src/features/event/domain/validation/appointment_validator.dart';

import '../../support/event_builders.dart';
import '../../support/fake_appointment_repository.dart';

void main() {
  SaveAppointment useCase(FakeAppointmentRepository repo) =>
      SaveAppointment(repo, const [EmployeeFreeRule(), RoomFreeRule(), ClientFreeRule()]);

  Matcher validationError(String message) =>
      throwsA(isA<ValidationException>().having((e) => e.messages, 'messages', contains(message)));

  test('creates a new appointment when nothing conflicts', () async {
    final repo = FakeAppointmentRepository();

    final id = await useCase(repo)(appointment(id: -1, employeeId: 1, roomId: 1, clientId: 1));

    expect(id, 100);
    expect(repo.created, hasLength(1));
  });

  test('rejects a conflict and saves nothing', () async {
    final repo = FakeAppointmentRepository([appointment(id: 1, start: t(10))]);

    await expectLater(
      useCase(repo)(appointment(id: -1, start: t(10, 30), roomId: 2, clientId: 2)),
      validationError(AppointmentValidator.employeeBusy),
    );
    expect(repo.created, isEmpty);
  });

  test('reports all conflicts at once', () async {
    final repo = FakeAppointmentRepository([appointment(id: 1, start: t(10))]);

    await expectLater(
      useCase(repo)(appointment(id: -1, start: t(10, 30))), // той самий майстер, кімната й клієнт
      throwsA(isA<ValidationException>().having((e) => e.messages, 'messages', hasLength(3))),
    );
  });

  test('editing does not conflict with itself', () async {
    final repo = FakeAppointmentRepository([appointment(id: 1, start: t(10))]);

    await useCase(repo)(appointment(id: 1, start: t(10, 15))); // зсув того самого запису

    expect(repo.updated, hasLength(1));
  });

  test('cancelled and deleted appointments do not block', () async {
    final repo = FakeAppointmentRepository([
      appointment(id: 1, status: AppointmentStatus.cancelled),
      appointment(id: 2, deletedAt: t(0)),
    ]);

    await useCase(repo)(appointment(id: -1));

    expect(repo.created, hasLength(1));
  });

  test('a cancelled candidate is saved without conflict check', () async {
    final repo = FakeAppointmentRepository([appointment(id: 1)]);

    await useCase(repo)(appointment(id: -1, status: AppointmentStatus.cancelled));

    expect(repo.created, hasLength(1));
  });

  test('an invalid appointment never reaches the repository', () async {
    final repo = FakeAppointmentRepository();

    await expectLater(useCase(repo)(appointment(employeeId: 0)), validationError(AppointmentValidator.selectRequired));
    expect(repo.findCalls, 0);
  });
}
