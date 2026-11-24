// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_list_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RoomShowDeleted)
final roomShowDeletedProvider = RoomShowDeletedProvider._();

final class RoomShowDeletedProvider
    extends $NotifierProvider<RoomShowDeleted, bool> {
  RoomShowDeletedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'roomShowDeletedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$roomShowDeletedHash();

  @$internal
  @override
  RoomShowDeleted create() => RoomShowDeleted();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$roomShowDeletedHash() => r'b3e57c6d18c7cd8f264e0e6c3f0c81b9a04ae73f';

abstract class _$RoomShowDeleted extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(RoomListController)
final roomListControllerProvider = RoomListControllerProvider._();

final class RoomListControllerProvider
    extends $AsyncNotifierProvider<RoomListController, List<Room>> {
  RoomListControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'roomListControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$roomListControllerHash();

  @$internal
  @override
  RoomListController create() => RoomListController();
}

String _$roomListControllerHash() =>
    r'e27bc45bffc1a714ad4c1e0e8f06ea7a44625787';

abstract class _$RoomListController extends $AsyncNotifier<List<Room>> {
  FutureOr<List<Room>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Room>>, List<Room>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Room>>, List<Room>>,
              AsyncValue<List<Room>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
