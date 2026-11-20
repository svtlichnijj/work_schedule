// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(appointmentRepository)
final appointmentRepositoryProvider = AppointmentRepositoryProvider._();

final class AppointmentRepositoryProvider
    extends
        $FunctionalProvider<
          AppointmentRepository,
          AppointmentRepository,
          AppointmentRepository
        >
    with $Provider<AppointmentRepository> {
  AppointmentRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appointmentRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appointmentRepositoryHash();

  @$internal
  @override
  $ProviderElement<AppointmentRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AppointmentRepository create(Ref ref) {
    return appointmentRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppointmentRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppointmentRepository>(value),
    );
  }
}

String _$appointmentRepositoryHash() =>
    r'841ccaf25a5313bd0629d24a586f8c1279014a27';

@ProviderFor(appointmentRules)
final appointmentRulesProvider = AppointmentRulesProvider._();

final class AppointmentRulesProvider
    extends
        $FunctionalProvider<
          List<AppointmentRule>,
          List<AppointmentRule>,
          List<AppointmentRule>
        >
    with $Provider<List<AppointmentRule>> {
  AppointmentRulesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appointmentRulesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appointmentRulesHash();

  @$internal
  @override
  $ProviderElement<List<AppointmentRule>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<AppointmentRule> create(Ref ref) {
    return appointmentRules(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<AppointmentRule> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<AppointmentRule>>(value),
    );
  }
}

String _$appointmentRulesHash() => r'93215ae5bedbc94fd3d07a7429b00360e51ba673';

@ProviderFor(saveAppointment)
final saveAppointmentProvider = SaveAppointmentProvider._();

final class SaveAppointmentProvider
    extends
        $FunctionalProvider<SaveAppointment, SaveAppointment, SaveAppointment>
    with $Provider<SaveAppointment> {
  SaveAppointmentProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveAppointmentProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveAppointmentHash();

  @$internal
  @override
  $ProviderElement<SaveAppointment> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SaveAppointment create(Ref ref) {
    return saveAppointment(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaveAppointment value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaveAppointment>(value),
    );
  }
}

String _$saveAppointmentHash() => r'd24e7084ed2c8d10d192dbf1a1e3cb1f5bdbd31f';

@ProviderFor(appointmentById)
final appointmentByIdProvider = AppointmentByIdFamily._();

final class AppointmentByIdProvider
    extends
        $FunctionalProvider<
          AsyncValue<Appointment>,
          Appointment,
          FutureOr<Appointment>
        >
    with $FutureModifier<Appointment>, $FutureProvider<Appointment> {
  AppointmentByIdProvider._({
    required AppointmentByIdFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'appointmentByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$appointmentByIdHash();

  @override
  String toString() {
    return r'appointmentByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Appointment> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Appointment> create(Ref ref) {
    final argument = this.argument as int;
    return appointmentById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AppointmentByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$appointmentByIdHash() => r'0cbb0d4bbfd33b88dfee44400b432c11ff2f40e7';

final class AppointmentByIdFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Appointment>, int> {
  AppointmentByIdFamily._()
    : super(
        retry: null,
        name: r'appointmentByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AppointmentByIdProvider call(int id) =>
      AppointmentByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'appointmentByIdProvider';
}
