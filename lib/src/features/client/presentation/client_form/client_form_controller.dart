import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:work_schedule/src/features/client/domain/entities/client.dart';
import 'package:work_schedule/src/features/client/presentation/client_list/client_list_controller.dart';

part 'client_form_controller.g.dart';

@riverpod
class ClientFormController extends _$ClientFormController {
  @override
  FutureOr<void> build() {}

  Future<bool> submit(Client client) async {
    state = const AsyncLoading();

    final result = await AsyncValue.guard(() => ref.read(clientListControllerProvider.notifier).save(client));

    if (!ref.mounted) return false;

    state = result;

    return !result.hasError;
  }
}
