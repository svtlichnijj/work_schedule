// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(appointmentsByDay)
final appointmentsByDayProvider = AppointmentsByDayProvider._();

final class AppointmentsByDayProvider
    extends
        $FunctionalProvider<
          Map<DateTime, List<Appointment>>,
          Map<DateTime, List<Appointment>>,
          Map<DateTime, List<Appointment>>
        >
    with $Provider<Map<DateTime, List<Appointment>>> {
  AppointmentsByDayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appointmentsByDayProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appointmentsByDayHash();

  @$internal
  @override
  $ProviderElement<Map<DateTime, List<Appointment>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Map<DateTime, List<Appointment>> create(Ref ref) {
    return appointmentsByDay(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<DateTime, List<Appointment>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<DateTime, List<Appointment>>>(
        value,
      ),
    );
  }
}

String _$appointmentsByDayHash() => r'9c2a7d5655b4995a4ddf4bdb3d9dc268196d860a';

@ProviderFor(dayLoads)
final dayLoadsProvider = DayLoadsProvider._();

final class DayLoadsProvider
    extends
        $FunctionalProvider<
          Map<DateTime, DayLoad>,
          Map<DateTime, DayLoad>,
          Map<DateTime, DayLoad>
        >
    with $Provider<Map<DateTime, DayLoad>> {
  DayLoadsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dayLoadsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dayLoadsHash();

  @$internal
  @override
  $ProviderElement<Map<DateTime, DayLoad>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Map<DateTime, DayLoad> create(Ref ref) {
    return dayLoads(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<DateTime, DayLoad> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<DateTime, DayLoad>>(value),
    );
  }
}

String _$dayLoadsHash() => r'8864d1c64c5c76cfa8eb51da14238890490a9a9c';

@ProviderFor(selectedDaySlots)
final selectedDaySlotsProvider = SelectedDaySlotsProvider._();

final class SelectedDaySlotsProvider
    extends $FunctionalProvider<List<TimeSlot>, List<TimeSlot>, List<TimeSlot>>
    with $Provider<List<TimeSlot>> {
  SelectedDaySlotsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedDaySlotsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedDaySlotsHash();

  @$internal
  @override
  $ProviderElement<List<TimeSlot>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<TimeSlot> create(Ref ref) {
    return selectedDaySlots(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<TimeSlot> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<TimeSlot>>(value),
    );
  }
}

String _$selectedDaySlotsHash() => r'0f8b6e6cddd46c606b48008a3c19e4035207c24d';
