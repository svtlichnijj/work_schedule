import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:work_schedule/src/features/room/application/room_providers.dart';
import 'package:work_schedule/src/features/room/domain/entities/room.dart';

part 'room_list_controller.g.dart';

@riverpod
class RoomShowDeleted extends _$RoomShowDeleted {
  @override
  bool build() => false;

  void toggle() => state = !state;
}

@riverpod
class RoomListController extends _$RoomListController {
  @override
  Future<List<Room>> build() {
    final withDeleted = ref.watch(roomShowDeletedProvider);
    return ref.watch(roomRepositoryProvider).getAll(withOccupied: true, withDeleted: withDeleted);
  }

  Future<void> save(Room room) async {
    final repository = ref.read(roomRepositoryProvider);

    if (room.isNew) {
      await repository.create(room);
    } else {
      await repository.update(room);
    }

    await _reload();
  }

  Future<void> remove(int id) async {
    await ref.read(roomRepositoryProvider).softDelete(id);
    await _reload();
  }

  Future<void> restore(int id) async {
    await ref.read(roomRepositoryProvider).restore(id);
    await _reload();
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    try {
      await future;
    } catch (_) {}
  }

  Future<void> _reload() async {
    ref.invalidateSelf();
    await future;
  }
}
