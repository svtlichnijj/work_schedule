import 'package:work_schedule/src/core/domain/entities/employee.dart';
import 'package:work_schedule/src/core/domain/entities/service.dart';
import 'package:work_schedule/src/features/client/client.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';
import 'package:work_schedule/src/features/room/room.dart';

class AppointmentView {
  final Appointment appointment;
  final Client? client;
  final Room? room;
  final Employee? employee;
  final Service? service;

  const AppointmentView({required this.appointment, this.client, this.room, this.employee, this.service});

  String get clientName => client?.fullName ?? 'Client #${appointment.clientId}';
  String get roomName => room?.name ?? 'Room #${appointment.roomId}';
  String get employeeName => employee?.name ?? 'Employee #${appointment.employeeId}';
  String get serviceName => service?.name ?? 'Service #${appointment.serviceId}';
}
