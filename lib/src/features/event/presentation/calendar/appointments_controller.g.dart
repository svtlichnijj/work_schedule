// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointments_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AppointmentsController)
final appointmentsControllerProvider = AppointmentsControllerProvider._();

final class AppointmentsControllerProvider
    extends $AsyncNotifierProvider<AppointmentsController, List<Appointment>> {
  AppointmentsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appointmentsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appointmentsControllerHash();

  @$internal
  @override
  AppointmentsController create() => AppointmentsController();
}

String _$appointmentsControllerHash() =>
    r'8c676868868217b020e700804f08c9a060597b55';

abstract class _$AppointmentsController
    extends $AsyncNotifier<List<Appointment>> {
  FutureOr<List<Appointment>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<Appointment>>, List<Appointment>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Appointment>>, List<Appointment>>,
              AsyncValue<List<Appointment>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
