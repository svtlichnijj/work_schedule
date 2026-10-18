// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RoomFormController)
final roomFormControllerProvider = RoomFormControllerProvider._();

final class RoomFormControllerProvider
    extends $AsyncNotifierProvider<RoomFormController, void> {
  RoomFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'roomFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$roomFormControllerHash();

  @$internal
  @override
  RoomFormController create() => RoomFormController();
}

String _$roomFormControllerHash() =>
    r'9980108b6c81a3d4fb28a39b53bb10e9bbd18e06';

abstract class _$RoomFormController extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
