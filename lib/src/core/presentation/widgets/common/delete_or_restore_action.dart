import 'package:flutter/material.dart';

enum _ActionVisualType {
  dismissible,
  popup,
}

class DeleteOrRestoreAction extends StatelessWidget {
  final bool isDeleted;
  final _ActionVisualType _type;

  const DeleteOrRestoreAction.dismissible({super.key, required this.isDeleted}) : _type = _ActionVisualType.dismissible;

  const DeleteOrRestoreAction.popup({super.key, required this.isDeleted}) : _type = _ActionVisualType.popup;

  @override
  Widget build(BuildContext context) {
    switch (_type) {
      case _ActionVisualType.dismissible:
        return _buildDismissible();
      case _ActionVisualType.popup:
        return _buildPopup();
    }
  }

  Widget _buildDismissible() {
    List<Widget> list = [];
    const TextStyle textStyle = TextStyle(color: Colors.white, fontWeight: FontWeight.w700);

    if (isDeleted) {
      list = [const Icon(Icons.restore_from_trash, color: Colors.white), const Text('Restore', style: textStyle)];
    } else {
      list = [const Icon(Icons.delete, color: Colors.white), const Text('Delete', style: textStyle)];
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: list,
    );
  }

  Row _buildPopup() {
    if (isDeleted) {
      return const Row(children: [Icon(Icons.restore_from_trash, color: Colors.orange), Text('Restore')]);
    } else {
      return const Row(children: [Icon(Icons.delete, color: Colors.red), Text('Delete')]);
    }
  }
}
