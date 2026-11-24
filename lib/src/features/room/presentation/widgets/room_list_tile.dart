import 'package:flutter/material.dart';

import 'package:work_schedule/src/core/presentation/widgets/common/deleted_at_list_label.dart';
import 'package:work_schedule/src/features/room/domain/entities/room.dart';

class RoomListTile extends StatelessWidget {
  final Room room;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onRestore;

  const RoomListTile({
    super.key,
    required this.room,
    required this.onEdit,
    required this.onDelete,
    required this.onRestore,
  });

  @override
  Widget build(BuildContext context) {
    return room.isDeleted
        ? _roomTileDeleted()
        : ListTile(
            title: Text(room.name),
            subtitle: _capacitySubTitle(),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              onPressed: onDelete,
            ),
            onTap: onEdit,
          );
  }

  ListTile _roomTileDeleted() {
    return ListTile(
      title: Text(room.name, style: const TextStyle(decoration: TextDecoration.lineThrough)),
      subtitle: _capacitySubTitle(),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          DeletedAtListLabel(deletedAt: room.deletedAt),
          IconButton(
            icon: const Icon(Icons.restore_from_trash, color: Colors.orange),
            onPressed: onRestore,
          ),
        ],
      ),
      onTap: null,
    );
  }

  Text _capacitySubTitle() {
    return Text('Capacity: ${room.capacity} | ${room.isAvailable ? 'Available' : 'Unavailable'}');
  }
}
