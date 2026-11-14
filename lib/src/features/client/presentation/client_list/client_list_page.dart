import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:work_schedule/src/features/client/domain/validation/client_validator.dart';
import 'package:work_schedule/src/features/client/presentation/client_form/client_form_page.dart';
import 'package:work_schedule/src/features/client/presentation/client_list/client_list_controller.dart';
import 'package:work_schedule/src/features/client/presentation/client_list/widgets/client_filter_bar.dart';
import 'package:work_schedule/src/features/client/presentation/client_list/widgets/client_list_tile.dart';

class ClientListPage extends ConsumerWidget {
  const ClientListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(clientListFilterControllerProvider);
    final filters = ref.read(clientListFilterControllerProvider.notifier);
    final clientsState = ref.watch(clientListControllerProvider);
    final controller = ref.read(clientListControllerProvider.notifier);

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: controller.refresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverAppBar(
              floating: true,
              snap: true,
              automaticallyImplyLeading: false,
              toolbarHeight: 56,
              titleSpacing: 16,
              title: ClientFilterBar(
                filter: filter,
                onOnlyActiveChanged: filters.setOnlyActive,
                onWithDeletedChanged: filters.setWithDeleted,
              ),
            ),
            clientsState.when(
              skipLoadingOnReload: true,
              loading: () =>
                  const SliverFillRemaining(hasScrollBody: false, child: Center(child: CircularProgressIndicator())),
              error: (error, _) => SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Error: $error'),
                      TextButton(onPressed: controller.refresh, child: const Text('Retry')),
                    ],
                  ),
                ),
              ),
              data: (clients) => clients.isEmpty
                  ? const SliverFillRemaining(hasScrollBody: false, child: Center(child: Text('No clients found')))
                  : SliverPadding(
                      padding: const EdgeInsets.only(bottom: 88),
                      sliver: SliverList.builder(
                        itemCount: clients.length,
                        itemBuilder: (_, index) {
                          final client = clients[index];
                          return ClientListTile(
                            key: ValueKey(client.id),
                            client: client,
                            onEdit: () => ClientFormPage.open(context, clientId: client.id),
                            onDelete: () =>
                                _run(context, () => controller.remove(client.id), ClientValidator.deleteFailed),
                            onRestore: () =>
                                _run(context, () => controller.restore(client.id), ClientValidator.restoreFailed),
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        onPressed: () => ClientFormPage.open(context),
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
      ).showSnackBar(SnackBar(content: Text(ClientValidator.describe(e, fallback: fallback))));
    }
  }
}
