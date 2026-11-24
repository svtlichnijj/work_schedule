import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';

import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';
import 'package:work_schedule/src/features/event/domain/extensions/date_time_x.dart';
import 'package:work_schedule/src/features/event/domain/services/schedule_calculator.dart';
import 'package:work_schedule/src/features/event/presentation/appointment_form/appointment_form_page.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/appointment_filter_controller.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/calendar_controller.dart';
import 'package:work_schedule/src/features/event/presentation/calendar/calendar_providers.dart';

class EventsCalendar extends ConsumerWidget {
  const EventsCalendar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = ref.watch(calendarControllerProvider);
    final byDay = ref.watch(appointmentsByDayProvider);
    final controller = ref.read(calendarControllerProvider.notifier);
    final scheme = Theme.of(context).colorScheme;
    final loads = ref.watch(dayLoadsProvider);

    return TableCalendar<Appointment>(
      firstDay: DateTime.utc(2020, 1, 1),
      lastDay: DateTime.utc(2100, 12, 31),
      focusedDay: ui.focusedDay,
      // locale: 'uk_UA',
      calendarFormat: ui.format,
      availableCalendarFormats: const {
        CalendarFormat.month: 'Month',
        CalendarFormat.twoWeeks: '2 weeks',
        CalendarFormat.week: 'Week',
      },
      startingDayOfWeek: StartingDayOfWeek.monday,

      selectedDayPredicate: (day) => isSameDay(ui.selectedDay, day),
      eventLoader: (day) => byDay[day.dateOnlyUtc] ?? const [],

      onDaySelected: controller.selectDay,
      onPageChanged: controller.changePage,
      onFormatChanged: controller.changeFormat,
      onDayLongPressed: (day, focused) {
        controller.selectDay(day, focused);
        final filter = ref.read(appointmentFilterControllerProvider);
        AppointmentFormPage.open(
          context,
          start: DateTime(day.year, day.month, day.day, 9),
          employeeId: filter.employeeId,
          clientId: filter.clientId,
          roomId: filter.roomId,
        );
      },

      headerStyle: const HeaderStyle(titleCentered: true, formatButtonShowsNext: false),
      calendarStyle: CalendarStyle(
        outsideDaysVisible: false,
        todayDecoration: BoxDecoration(color: scheme.primary.withValues(alpha: 0.35), shape: BoxShape.circle),
        selectedDecoration: BoxDecoration(color: scheme.primary, shape: BoxShape.circle),
      ),

      calendarBuilders: CalendarBuilders<Appointment>(
        markerBuilder: (context, day, events) {
          final load = loads[day.dateOnlyUtc];
          if (load == null || load.count == 0) return null;
          return Positioned(bottom: 4, child: _LoadBar(load: load));
        },
      ),
    );
  }
}

class _LoadBar extends StatelessWidget {
  final DayLoad load;

  const _LoadBar({required this.load});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      height: 4,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(2),
        child: Stack(
          fit: StackFit.expand,
          children: [
            const ColoredBox(color: Colors.black12),
            FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: load.busyRatio.clamp(0.15, 1.0),
              child: ColoredBox(color: _color),
            ),
          ],
        ),
      ),
    );
  }

  Color get _color => load.busyRatio >= 0.9
      ? Colors.red
      : load.busyRatio >= 0.5
      ? Colors.orange
      : Colors.green;
}
