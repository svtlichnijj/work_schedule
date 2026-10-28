// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ClientFormController)
final clientFormControllerProvider = ClientFormControllerProvider._();

final class ClientFormControllerProvider
    extends $AsyncNotifierProvider<ClientFormController, void> {
  ClientFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clientFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clientFormControllerHash();

  @$internal
  @override
  ClientFormController create() => ClientFormController();
}

String _$clientFormControllerHash() =>
    r'b48c736900e9fa8ed34934f5e28811f6b68f7139';

abstract class _$ClientFormController extends $AsyncNotifier<void> {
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
