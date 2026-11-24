// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment_filter_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AppointmentFilterController)
final appointmentFilterControllerProvider =
    AppointmentFilterControllerProvider._();

final class AppointmentFilterControllerProvider
    extends $NotifierProvider<AppointmentFilterController, AppointmentFilter> {
  AppointmentFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appointmentFilterControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appointmentFilterControllerHash();

  @$internal
  @override
  AppointmentFilterController create() => AppointmentFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppointmentFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppointmentFilter>(value),
    );
  }
}

String _$appointmentFilterControllerHash() =>
    r'e3bfec2fecb34edb60c1122185807cae7105231a';

abstract class _$AppointmentFilterController
    extends $Notifier<AppointmentFilter> {
  AppointmentFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AppointmentFilter, AppointmentFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AppointmentFilter, AppointmentFilter>,
              AppointmentFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
