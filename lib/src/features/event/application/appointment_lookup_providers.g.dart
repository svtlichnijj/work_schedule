// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment_lookup_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(appointmentLookups)
final appointmentLookupsProvider = AppointmentLookupsProvider._();

final class AppointmentLookupsProvider
    extends
        $FunctionalProvider<
          AsyncValue<AppointmentLookups>,
          AppointmentLookups,
          FutureOr<AppointmentLookups>
        >
    with
        $FutureModifier<AppointmentLookups>,
        $FutureProvider<AppointmentLookups> {
  AppointmentLookupsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appointmentLookupsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appointmentLookupsHash();

  @$internal
  @override
  $FutureProviderElement<AppointmentLookups> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AppointmentLookups> create(Ref ref) {
    return appointmentLookups(ref);
  }
}

String _$appointmentLookupsHash() =>
    r'c73bd2717d39d4a111ad2c78b33585584457f8d9';
