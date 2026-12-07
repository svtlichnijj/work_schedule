import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/features/event/domain/entities/appointment_status.dart';
import 'package:work_schedule/src/features/event/domain/services/schedule_calculator.dart';

import '../../support/event_builders.dart';

void main() {
  const calculator = ScheduleCalculator(); // 09:00-20:00 (660 хв), мінімальний вільний проміжок 15 хв

  group('load', () {
    test('empty day', () {
      final load = calculator.load(testDay, []);

      expect(load.count, 0);
      expect(load.busyRatio, 0);
    });

    test('overlapping appointments are merged, not added twice', () {
      final load = calculator.load(testDay, [
        appointment(id: 1, start: t(9)),
        appointment(id: 2, start: t(9, 30)), // разом зайнято 9:00-10:30 = 90 хв
      ]);

      expect(load.count, 2);
      expect(load.busyRatio, closeTo(90 / 660, 1e-9));
    });

    test('time outside working hours is clipped', () {
      final load = calculator.load(testDay, [appointment(start: t(8), duration: const Duration(hours: 2))]);

      expect(load.busyRatio, closeTo(60 / 660, 1e-9)); // лише 9:00-10:00
    });

    test('cancelled appointments are ignored', () {
      final load = calculator.load(testDay, [appointment(status: AppointmentStatus.cancelled)]);

      expect(load.count, 0);
      expect(load.busyRatio, 0);
    });
  });

  group('slots', () {
    List<SlotKind> kinds(List<TimeSlot> s) => s.map((x) => x.kind).toList();

    test('without gaps: appointments in chronological order', () {
      final slots = calculator.slots(testDay, [
        appointment(id: 2, start: t(12)),
        appointment(id: 1, start: t(10)),
      ], withFreeGaps: false);

      expect(slots.map((s) => s.appointment!.id), [1, 2]);
    });

    test('with gaps: free time before, between and after', () {
      final slots = calculator.slots(testDay, [
        appointment(id: 1, start: t(10)),
        appointment(id: 2, start: t(12)),
      ], withFreeGaps: true);

      expect(kinds(slots), [SlotKind.free, SlotKind.appointment, SlotKind.free, SlotKind.appointment, SlotKind.free]);
      expect((slots.first.start, slots.first.end), (t(9), t(10)));
      expect(slots.last.end, t(20));
    });

    test('gaps shorter than the minimum are not shown', () {
      final slots = calculator.slots(testDay, [
        appointment(id: 1, start: t(9), duration: const Duration(minutes: 50)),
        appointment(id: 2, start: t(10)),
      ], withFreeGaps: true);

      expect(slots.where((s) => s.kind == SlotKind.free).first.start, t(11)); // 10 хв між записами пропущено
    });

    test('cancelled appointments do not occupy time and are listed after the timeline', () {
      final slots = calculator.slots(testDay, [
        appointment(start: t(10), status: AppointmentStatus.cancelled),
      ], withFreeGaps: true);

      expect(kinds(slots), [SlotKind.free, SlotKind.appointment]);
      expect((slots.first.start, slots.first.end), (t(9), t(20))); // скасований запис вільного часу не зменшує
      expect(slots.last.appointment!.isCancelled, isTrue);
    });

    test('the timeline stays chronological, cancelled ones go last', () {
      final slots = calculator.slots(testDay, [
        appointment(id: 1, start: t(9), status: AppointmentStatus.cancelled),
        appointment(id: 2, start: t(10)),
      ], withFreeGaps: true);

      expect(kinds(slots), [SlotKind.free, SlotKind.appointment, SlotKind.free, SlotKind.appointment]);
      expect(slots[1].appointment!.id, 2); // активний запис на шкалі
      expect(slots.last.appointment!.id, 1); // скасований в кінці
    });

    test('an appointment that started before opening does not create a negative gap', () {
      final slots = calculator.slots(testDay, [
        appointment(start: t(8), duration: const Duration(hours: 2)),
      ], withFreeGaps: true);

      expect(slots.last.start, t(10));
    });
  });
}
