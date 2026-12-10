import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:work_schedule/src/app/app_routes.dart';
import 'package:work_schedule/src/features/event/application/event_providers.dart';
import 'package:work_schedule/src/features/event/presentation/appointment_form/widgets/appointment_form.dart';

class AppointmentFormPage extends ConsumerWidget {
  final int? appointmentId;
  final DateTime? start;
  final int? employeeId;
  final int? clientId;
  final int? roomId;

  const AppointmentFormPage({
    super.key,
    this.appointmentId,
    this.start,
    this.employeeId,
    this.clientId,
    this.roomId,
  });

  static Future<void> open(
    BuildContext context, {
    int? appointmentId,
    DateTime? start,
    int? employeeId,
    int? clientId,
    int? roomId,
  }) => context.push<void>(
    appointmentId == null
        ? AppRoutes.appointmentNew(
            start: start,
            employeeId: employeeId,
            clientId: clientId,
            roomId: roomId,
          )
        : AppRoutes.appointmentEdit(appointmentId),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = appointmentId;
    if (id == null) {
      return AppointmentForm(
        start: start,
        employeeId: employeeId,
        clientId: clientId,
        roomId: roomId,
      );
    }

    return ref
        .watch(appointmentByIdProvider(id))
        .when(
          loading: () =>
              const Scaffold(body: Center(child: CircularProgressIndicator())),
          error: (e, _) => Scaffold(
            appBar: AppBar(),
            body: Center(child: Text('Error: $e')),
          ),
          data: (appointment) => AppointmentForm(initial: appointment),
        );
  }
}
