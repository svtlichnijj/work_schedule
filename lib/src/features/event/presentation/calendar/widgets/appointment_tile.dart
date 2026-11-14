import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';
import 'package:work_schedule/src/features/event/read_models/appointment_view.dart';

enum _TileAction { toggleCancel, delete }

class AppointmentTile extends StatelessWidget {
  final Appointment appointment;
  final AppointmentView? view;
  final VoidCallback onEdit;
  final VoidCallback onToggleCancel;
  final VoidCallback onDelete;

  const AppointmentTile({
    super.key,
    required this.appointment,
    required this.view,
    required this.onEdit,
    required this.onToggleCancel,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final hm = DateFormat.Hm();
    final cancelled = appointment.isCancelled;
    final strike = cancelled ? const TextStyle(decoration: TextDecoration.lineThrough) : null;

    return ListTile(
      leading: Text('${hm.format(appointment.start)}\n${hm.format(appointment.end)}', textAlign: TextAlign.center),
      title: Text(view?.clientName ?? 'Client #${appointment.clientId}', style: strike),
      subtitle: view == null
          ? null
          : Text('${view!.serviceName} · ${view!.employeeName} · ${view!.roomName}', style: strike),
      trailing: PopupMenuButton<_TileAction>(
        onSelected: (a) => switch (a) {
          _TileAction.toggleCancel => onToggleCancel(),
          _TileAction.delete => onDelete(),
        },
        itemBuilder: (_) => [
          PopupMenuItem(value: _TileAction.toggleCancel, child: Text(cancelled ? 'Restore booking' : 'Cancel booking')),
          const PopupMenuItem(value: _TileAction.delete, child: Text('Delete')),
        ],
      ),
      onTap: onEdit,
    );
  }
}
