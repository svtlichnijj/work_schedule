import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:work_schedule/src/features/event/domain/filters/appointment_filter.dart';

part 'appointment_filter_controller.g.dart';

@riverpod
class AppointmentFilterController extends _$AppointmentFilterController {
  @override
  AppointmentFilter build() => const AppointmentFilter();

  void setEmployee(int? id) => state = state.copyWith(employeeId: id);
  void setClient(int? id) => state = state.copyWith(clientId: id);
  void setRoom(int? id) => state = state.copyWith(roomId: id);
  void setIncludeCancelled(bool value) => state = state.copyWith(includeCancelled: value);
  void clear() => state = const AppointmentFilter();
}
