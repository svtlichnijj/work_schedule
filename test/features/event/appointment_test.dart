import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/features/event/domain/entities/appointment_status.dart';

import '../../support/event_builders.dart';

void main() {
  test('end = start + duration', () {
    expect(appointment(start: t(10), duration: const Duration(minutes: 90)).end, t(11, 30));
  });

  group('overlaps', () {
    test('adjacent appointments do not overlap', () {
      final a = appointment(start: t(10));
      final b = appointment(start: t(11));

      expect(a.overlaps(b), isFalse);
      expect(b.overlaps(a), isFalse);
    });

    test('partial and nested overlap, both directions', () {
      final a = appointment(start: t(10));
      final partial = appointment(start: t(10, 30));
      final nested = appointment(start: t(10, 15), duration: const Duration(minutes: 15));

      expect(a.overlaps(partial) && partial.overlaps(a), isTrue);
      expect(a.overlaps(nested) && nested.overlaps(a), isTrue);
    });
  });

  test('cancelled and deleted appointments do not block the slot', () {
    expect(appointment().blocksSlot, isTrue);
    expect(appointment(status: AppointmentStatus.cancelled).blocksSlot, isFalse);
    expect(appointment(deletedAt: t(0)).blocksSlot, isFalse);
  });
}
