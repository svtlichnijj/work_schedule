import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/deleted_at_list_label.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/filter_header.dart';
import 'package:work_schedule/src/features/room/domain/entities/room.dart';
import 'package:work_schedule/src/features/room/domain/validation/room_validator.dart';
import 'package:work_schedule/src/features/room/presentation/room_list_controller.dart';
import 'package:work_schedule/src/features/room/presentation/widgets/room_bottom_sheet_form.dart';

class RoomListPage extends ConsumerWidget {
  const RoomListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final roomsState = ref.watch(roomListControllerProvider);
    final showDeleted = ref.watch(roomShowDeletedProvider);
    final controller = ref.read(roomListControllerProvider.notifier);

    return Scaffold(
      body: Column(
        children: [
          FilterHeader(
            includeDeleted: showDeleted,
            toggleIncludeDeleted: (_) => ref.read(roomShowDeletedProvider.notifier).toggle(),
          ),
          Expanded(
            child: roomsState.when(
              skipLoadingOnReload: true,
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Error: $error'),
                    TextButton(onPressed: controller.refresh, child: const Text('Retry')),
                  ],
                ),
              ),
              data: (rooms) => RefreshIndicator(
                onRefresh: controller.refresh,
                child: rooms.isEmpty
                    ? ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: const [SizedBox(height: 200, child: Center(child: Text('No rooms found')))],
                      )
                    : ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemCount: rooms.length,
                        itemBuilder: (_, index) => _buildTile(context, controller, rooms[index]),
                      ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        onPressed: () => _showRoomForm(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildTile(BuildContext context, RoomListController controller, Room room) {
    return room.isDeleted
        ? _buildTileDeleted(context, controller, room)
        : ListTile(
            title: Text(room.name),
            subtitle: _capacitySubTitle(room),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              onPressed: () => _run(context, () => controller.remove(room.id), RoomValidator.deleteFailed),
            ),
            onTap: () => _showRoomForm(context, room: room),
          );
  }

  Widget _buildTileDeleted(BuildContext context, RoomListController controller, Room room) {
    return ListTile(
      title: Row(
        children: [
          Expanded(
            child: Text(room.name, style: const TextStyle(decoration: TextDecoration.lineThrough)),
          ),
          DeletedAtListLabel(deletedAt: room.deletedAt),
        ],
      ),
      subtitle: _capacitySubTitle(room),
      trailing: IconButton(
        icon: const Icon(Icons.restore_from_trash, color: Colors.orange),
        onPressed: () => _run(context, () => controller.restore(room.id), RoomValidator.restoreFailed),
      ),
      onTap: null,
    );
  }

  Text _capacitySubTitle(Room room) {
    return Text('Capacity: ${room.capacity} | ${room.isAvailable ? 'Available' : 'Unavailable'}');
  }

  Future<void> _run(BuildContext context, Future<void> Function() action, String fallback) async {
    try {
      await action();
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(RoomValidator.describe(e, fallback: fallback))));
    }
  }

  void _showRoomForm(BuildContext context, {Room? room}) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => RoomBottomSheetForm(room: room),
    );
  }
}
