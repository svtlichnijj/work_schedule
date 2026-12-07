import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/features/event/application/event_providers.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/appointments_controller.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/calendar_controller.dart';

import '../../support/fake_appointment_repository.dart';

void main() {
  test('a day tap inside the month does not reload; changing the month does', () async {
    final repo = FakeAppointmentRepository();
    final container = ProviderContainer(overrides: [appointmentRepositoryProvider.overrideWithValue(repo)]);
    addTearDown(container.dispose);
    container.listen(appointmentsControllerProvider, (range, filter) {}); // тримає autoDispose-провайдер живим

    // дати Riverpod обробити перебудову, а потім дочекатись списку
    Future<void> settle() async {
      await Future<void>.delayed(Duration.zero);
      await container.read(appointmentsControllerProvider.future);
    }

    await settle();
    expect(repo.findCalls, 1);

    final calendar = container.read(calendarControllerProvider.notifier);
    final focused = container.read(calendarControllerProvider).focusedDay;

    final otherDay = DateTime(focused.year, focused.month, 2);
    calendar.selectDay(otherDay, otherDay);
    await settle();
    expect(repo.findCalls, 1); // діапазон не змінився

    calendar.changePage(DateTime(focused.year, focused.month + 1, 1));
    await settle();
    expect(repo.findCalls, 2); // новий місяць, новий запит
  });
}
