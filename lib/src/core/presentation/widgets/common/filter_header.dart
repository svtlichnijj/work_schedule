import 'package:flutter/material.dart';

class FilterHeader extends StatelessWidget {
  final bool includeDeleted;
  final ValueChanged<bool> toggleIncludeDeleted;

  const FilterHeader({
    Key? key,
    required this.includeDeleted,
    required this.toggleIncludeDeleted,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        children: [
          FilterChip(
            selected: includeDeleted,
            label: const Text('Show deleted'),
            onSelected: toggleIncludeDeleted,
          ),
          const Spacer(),
        ],
      ),
    );
  }
}
