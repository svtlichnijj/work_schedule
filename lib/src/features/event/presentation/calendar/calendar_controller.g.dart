// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CalendarController)
final calendarControllerProvider = CalendarControllerProvider._();

final class CalendarControllerProvider
    extends $NotifierProvider<CalendarController, CalendarState> {
  CalendarControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calendarControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calendarControllerHash();

  @$internal
  @override
  CalendarController create() => CalendarController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CalendarState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CalendarState>(value),
    );
  }
}

String _$calendarControllerHash() =>
    r'e7b0af2f43dad72dfea4a9cf08c3208c4487eb92';

abstract class _$CalendarController extends $Notifier<CalendarState> {
  CalendarState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CalendarState, CalendarState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CalendarState, CalendarState>,
              CalendarState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(visibleRange)
final visibleRangeProvider = VisibleRangeProvider._();

final class VisibleRangeProvider
    extends $FunctionalProvider<DateRange, DateRange, DateRange>
    with $Provider<DateRange> {
  VisibleRangeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'visibleRangeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$visibleRangeHash();

  @$internal
  @override
  $ProviderElement<DateRange> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DateRange create(Ref ref) {
    return visibleRange(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateRange value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateRange>(value),
    );
  }
}

String _$visibleRangeHash() => r'd0b2e761afab3a26fb044411694697306685ff3f';
