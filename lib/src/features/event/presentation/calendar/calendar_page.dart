import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:work_schedule/src/features/event/presentation/appointment_form/appointment_form_page.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/appointment_filter_controller.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/calendar_controller.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/widgets/appointment_filter_bar.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/widgets/day_agenda.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/widgets/events_calendar.dart';

class EventCalendarPage extends ConsumerWidget {
  const EventCalendarPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendar'),
        actions: [
          IconButton(
            icon: const Icon(Icons.today),
            tooltip: 'Today',
            onPressed: ref.read(calendarControllerProvider.notifier).goToToday,
          ),
        ],
      ),
      body: const Column(
        children: [
          AppointmentFilterBar(),
          EventsCalendar(),
          Divider(height: 1),
          Expanded(child: DayAgenda()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        onPressed: () {
          final day = ref.read(calendarControllerProvider).selectedDay ?? DateTime.now();
          final filter = ref.read(appointmentFilterControllerProvider);
          AppointmentFormPage.open(
            context,
            start: DateTime(day.year, day.month, day.day, 9),
            employeeId: filter.employeeId,
            clientId: filter.clientId,
            roomId: filter.roomId,
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
