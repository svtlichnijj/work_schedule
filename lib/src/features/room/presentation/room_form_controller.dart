import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:work_schedule/src/features/room/domain/entities/room.dart';
import 'package:work_schedule/src/features/room/presentation/room_list_controller.dart';

part 'room_form_controller.g.dart';

@riverpod
class RoomFormController extends _$RoomFormController {
  @override
  FutureOr<void> build() {}

  Future<bool> submit(Room room) async {
    state = const AsyncLoading();

    final result = await AsyncValue.guard(() => ref.read(roomListControllerProvider.notifier).save(room));

    if (!ref.mounted) return false;

    state = result;

    return !result.hasError;
  }
}
