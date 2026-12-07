import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/features/event/data/dtos/appointment_dto.dart';
import 'package:work_schedule/src/features/event/data/mappers/appointment_direct_mapper.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment_status.dart';

import '../../support/event_builders.dart';

void main() {
  const mapper = AppointmentDirectMapper();

  test('duration is stored as start/end and restored', () {
    final a = appointment(start: t(10), duration: const Duration(minutes: 45));
    final dto = mapper.toDto(a);

    expect(dto.endMs - dto.startMs, const Duration(minutes: 45).inMilliseconds);
    expect(mapper.toEntity(dto), a);
  });

  test('an unknown status falls back to scheduled', () {
    final dto = AppointmentDto(
      id: 1,
      employeeId: 1,
      serviceId: 1,
      clientId: 1,
      roomId: 1,
      startMs: t(10).millisecondsSinceEpoch,
      endMs: t(11).millisecondsSinceEpoch,
      status: 'rescheduled-in-the-future',
    );

    expect(mapper.toEntity(dto).status, AppointmentStatus.scheduled);
  });
}
