// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AppointmentFormController)
final appointmentFormControllerProvider = AppointmentFormControllerProvider._();

final class AppointmentFormControllerProvider
    extends $AsyncNotifierProvider<AppointmentFormController, void> {
  AppointmentFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appointmentFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appointmentFormControllerHash();

  @$internal
  @override
  AppointmentFormController create() => AppointmentFormController();
}

String _$appointmentFormControllerHash() =>
    r'72b25f2e608d4b4416e82b9c6b97110f87993b29';

abstract class _$AppointmentFormController extends $AsyncNotifier<void> {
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
