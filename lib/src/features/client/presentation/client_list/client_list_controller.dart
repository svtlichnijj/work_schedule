import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:work_schedule/src/features/client/application/client_providers.dart';
import 'package:work_schedule/src/features/client/domain/entities/client.dart';
import 'package:work_schedule/src/features/client/domain/filters/client_filter.dart';

part 'client_list_controller.g.dart';

@riverpod
class ClientListFilterController extends _$ClientListFilterController {
  @override
  ClientFilter build() => const ClientFilter();

  void setOnlyActive(bool value) => state = state.copyWith(onlyActive: value);
  void setWithDeleted(bool value) => state = state.copyWith(withDeleted: value);
}

@riverpod
class ClientListController extends _$ClientListController {
  @override
  Future<List<Client>> build() {
    final filter = ref.watch(clientListFilterControllerProvider);
    return ref.watch(clientRepositoryProvider).getAll(filter: filter);
  }

  Future<void> save(Client client) async {
    final repository = ref.read(clientRepositoryProvider);

    if (client.isNew) {
      await repository.create(client);
    } else {
      await repository.update(client);
    }

    await _reload();
  }

  Future<void> remove(int id) async {
    await ref.read(clientRepositoryProvider).softDelete(id);
    await _reload();
  }

  Future<void> restore(int id) async {
    await ref.read(clientRepositoryProvider).restore(id);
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
