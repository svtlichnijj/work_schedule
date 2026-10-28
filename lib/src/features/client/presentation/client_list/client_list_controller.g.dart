// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_list_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ClientListFilterController)
final clientListFilterControllerProvider =
    ClientListFilterControllerProvider._();

final class ClientListFilterControllerProvider
    extends $NotifierProvider<ClientListFilterController, ClientFilter> {
  ClientListFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clientListFilterControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clientListFilterControllerHash();

  @$internal
  @override
  ClientListFilterController create() => ClientListFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ClientFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ClientFilter>(value),
    );
  }
}

String _$clientListFilterControllerHash() =>
    r'90b330317497a16b41ddede14d3c4a93ed192196';

abstract class _$ClientListFilterController extends $Notifier<ClientFilter> {
  ClientFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ClientFilter, ClientFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ClientFilter, ClientFilter>,
              ClientFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(ClientListController)
final clientListControllerProvider = ClientListControllerProvider._();

final class ClientListControllerProvider
    extends $AsyncNotifierProvider<ClientListController, List<Client>> {
  ClientListControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clientListControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clientListControllerHash();

  @$internal
  @override
  ClientListController create() => ClientListController();
}

String _$clientListControllerHash() =>
    r'43b6177bb8d6ad40869ce9f290c1d9bf858d6c79';

abstract class _$ClientListController extends $AsyncNotifier<List<Client>> {
  FutureOr<List<Client>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Client>>, List<Client>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Client>>, List<Client>>,
              AsyncValue<List<Client>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
