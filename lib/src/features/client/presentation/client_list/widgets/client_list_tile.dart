import 'package:flutter/material.dart';

import 'package:work_schedule/src/core/presentation/widgets/common/deleted_at_list_label.dart';
import 'package:work_schedule/src/features/client/domain/entities/client.dart';

class ClientListTile extends StatelessWidget {
  final Client client;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onRestore;

  const ClientListTile({
    super.key,
    required this.client,
    required this.onEdit,
    required this.onDelete,
    required this.onRestore,
  });

  @override
  Widget build(BuildContext context) {
    return client.isDeleted
        ? _clientTileDeleted(context)
        : ListTile(
            title: Text(client.fullName),
            subtitle: _capacitySubTitle(),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              onPressed: onDelete,
            ),
            onTap: onEdit,
          );
  }

  ListTile _clientTileDeleted(BuildContext contextIn) {
    final grey = Theme.of(contextIn).disabledColor;

    return ListTile(
      title: Text(client.fullName, style: client.isActive ? null : TextStyle(color: grey)),
      subtitle: _capacitySubTitle(),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          DeletedAtListLabel(deletedAt: client.deletedAt),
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
    return Text([client.phoneNumber ?? '-', if (!client.isActive) 'Inactive'].join(' · '));
  }
}
