import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';

class WorkingWindow {
  final Duration opens;
  final Duration closes;

  const WorkingWindow({this.opens = const Duration(hours: 9), this.closes = const Duration(hours: 20)});
}

class DayLoad {
  final int count;
  final double busyRatio;

  const DayLoad({required this.count, required this.busyRatio});
}

enum SlotKind { free, appointment }

class TimeSlot {
  final SlotKind kind;
  final DateTime start;
  final DateTime end;
  final Appointment? appointment;

  const TimeSlot.free(this.start, this.end) : kind = SlotKind.free, appointment = null;
  TimeSlot.appointment(Appointment a) : kind = SlotKind.appointment, start = a.start, end = a.end, appointment = a;
}

class ScheduleCalculator {
  final WorkingWindow window;
  final Duration minFree;

  const ScheduleCalculator({this.window = const WorkingWindow(), this.minFree = const Duration(minutes: 15)});

  DateTime _at(DateTime day, Duration offset) =>
      DateTime(day.year, day.month, day.day, offset.inHours, offset.inMinutes % 60);

  List<({DateTime start, DateTime end})> _busy(DateTime day, Iterable<Appointment> list) {
    final from = _at(day, window.opens);
    final to = _at(day, window.closes);

    final clipped = [
      for (final a in list)
        if (a.blocksSlot) (start: a.start.isBefore(from) ? from : a.start, end: a.end.isAfter(to) ? to : a.end),
    ].where((i) => i.end.isAfter(i.start)).toList()..sort((a, b) => a.start.compareTo(b.start));

    final merged = <({DateTime start, DateTime end})>[];
    for (final i in clipped) {
      if (merged.isNotEmpty && !i.start.isAfter(merged.last.end)) {
        if (i.end.isAfter(merged.last.end)) {
          merged[merged.length - 1] = (start: merged.last.start, end: i.end);
        }
      } else {
        merged.add(i);
      }
    }
    return merged;
  }

  DayLoad load(DateTime day, List<Appointment> list) {
    final busy = _busy(day, list).fold<Duration>(Duration.zero, (s, i) => s + i.end.difference(i.start));
    final total = _at(day, window.closes).difference(_at(day, window.opens));
    final ratio = total.inMinutes == 0 ? 0.0 : (busy.inMinutes / total.inMinutes).clamp(0.0, 1.0).toDouble();

    return DayLoad(count: list.where((a) => a.blocksSlot).length, busyRatio: ratio);
  }

  List<TimeSlot> slots(DateTime day, List<Appointment> list, {required bool withFreeGaps}) {
    final items = [...list]..sort((a, b) => a.start.compareTo(b.start));

    if (!withFreeGaps) {
      return [for (final a in items) TimeSlot.appointment(a)];
    }

    final to = _at(day, window.closes);
    final result = <TimeSlot>[];
    var cursor = _at(day, window.opens);

    void addFree(DateTime start, DateTime end) {
      if (end.difference(start) >= minFree) result.add(TimeSlot.free(start, end));
    }

    final blockSlotItems = items.where((a) => a.blocksSlot);

    for (final a in blockSlotItems) {
      if (cursor.isBefore(to) && a.start.isAfter(cursor)) {
        addFree(cursor, a.start.isBefore(to) ? a.start : to);
      }

      result.add(TimeSlot.appointment(a));

      if (a.end.isAfter(cursor)) {
        cursor = a.end;
      }
    }

    if (cursor.isBefore(to)) {
      addFree(cursor, to);
    }

    result.addAll(items.where((a) => !a.blocksSlot).map(TimeSlot.appointment));

    return result;
  }
}
