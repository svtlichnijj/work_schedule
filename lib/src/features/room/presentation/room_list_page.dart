import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:work_schedule/src/core/presentation/widgets/common/filter_header.dart';
import 'package:work_schedule/src/features/room/domain/validation/room_validator.dart';
import 'package:work_schedule/src/features/room/presentation/room_list_controller.dart';
import 'package:work_schedule/src/features/room/presentation/widgets/room_bottom_sheet_form.dart';
import 'package:work_schedule/src/features/room/presentation/widgets/room_list_tile.dart';

class RoomListPage extends ConsumerWidget {
  const RoomListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final roomsState = ref.watch(roomListControllerProvider);
    final controller = ref.read(roomListControllerProvider.notifier);

    return Scaffold(
      body: Column(
        children: [
          FilterHeader(
            includeDeleted: ref.watch(roomShowDeletedProvider),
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
                        itemBuilder: (_, index) {
                          final room = rooms[index];
                          return RoomListTile(
                            key: ValueKey(room.id),
                            room: room,
                            onEdit: () => RoomBottomSheetForm.show(context, room: room),
                            onDelete: () => _run(context, () => controller.remove(room.id), RoomValidator.deleteFailed),
                            onRestore: () =>
                                _run(context, () => controller.restore(room.id), RoomValidator.restoreFailed),
                          );
                        },
                      ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        onPressed: () => RoomBottomSheetForm.show(context),
        child: const Icon(Icons.add),
      ),
    );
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
}
