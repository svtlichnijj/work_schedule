import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DeletedAtListLabel extends StatelessWidget {
  final dynamic deletedAt;

  const DeletedAtListLabel({super.key, required this.deletedAt});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        'Deleted\t${DateFormat('в H:m:ss,\n', 'uk_UA').add_yMMMd().format(deletedAt)}',
        style: const TextStyle(color: Colors.red, fontSize: 12),
      ),
    );
  }
}
