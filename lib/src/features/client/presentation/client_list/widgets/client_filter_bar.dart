import 'package:flutter/material.dart';

import 'package:work_schedule/src/features/client/domain/filters/client_filter.dart';

class ClientFilterBar extends StatelessWidget {
  final ClientFilter filter;
  final ValueChanged<bool> onOnlyActiveChanged;
  final ValueChanged<bool> onWithDeletedChanged;

  const ClientFilterBar({
    super.key,
    required this.filter,
    required this.onOnlyActiveChanged,
    required this.onWithDeletedChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          FilterChip(label: const Text('Only active'), selected: filter.onlyActive, onSelected: onOnlyActiveChanged),
          const SizedBox(width: 8),
          FilterChip(label: const Text('Show deleted'), selected: filter.withDeleted, onSelected: onWithDeletedChanged),
        ],
      ),
    );
  }
}
