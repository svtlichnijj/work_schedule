// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'core_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dataLayer)
final dataLayerProvider = DataLayerProvider._();

final class DataLayerProvider
    extends $FunctionalProvider<DataLayer, DataLayer, DataLayer>
    with $Provider<DataLayer> {
  DataLayerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dataLayerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dataLayerHash();

  @$internal
  @override
  $ProviderElement<DataLayer> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DataLayer create(Ref ref) {
    return dataLayer(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DataLayer value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DataLayer>(value),
    );
  }
}

String _$dataLayerHash() => r'ad74cc3e2e9b94889a019dd8893a4ccd41ec1537';

@ProviderFor(backend)
final backendProvider = BackendProvider._();

final class BackendProvider
    extends $FunctionalProvider<Backend, Backend, Backend>
    with $Provider<Backend> {
  BackendProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backendProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backendHash();

  @$internal
  @override
  $ProviderElement<Backend> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Backend create(Ref ref) {
    return backend(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Backend value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Backend>(value),
    );
  }
}

String _$backendHash() => r'ffb60c606495d03b6b584b1482eb5f8e162b372b';

@ProviderFor(sqliteConnection)
final sqliteConnectionProvider = SqliteConnectionProvider._();

final class SqliteConnectionProvider
    extends
        $FunctionalProvider<
          AbstractSqfliteProvider,
          AbstractSqfliteProvider,
          AbstractSqfliteProvider
        >
    with $Provider<AbstractSqfliteProvider> {
  SqliteConnectionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sqliteConnectionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sqliteConnectionHash();

  @$internal
  @override
  $ProviderElement<AbstractSqfliteProvider> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AbstractSqfliteProvider create(Ref ref) {
    return sqliteConnection(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AbstractSqfliteProvider value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AbstractSqfliteProvider>(value),
    );
  }
}

String _$sqliteConnectionHash() => r'fef1f7803d9ffd656c192477dda5c58b4997ded9';

@ProviderFor(firestoreIdGenerator)
final firestoreIdGeneratorProvider = FirestoreIdGeneratorProvider._();

final class FirestoreIdGeneratorProvider
    extends
        $FunctionalProvider<
          FirestoreIdGenerator,
          FirestoreIdGenerator,
          FirestoreIdGenerator
        >
    with $Provider<FirestoreIdGenerator> {
  FirestoreIdGeneratorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'firestoreIdGeneratorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$firestoreIdGeneratorHash();

  @$internal
  @override
  $ProviderElement<FirestoreIdGenerator> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FirestoreIdGenerator create(Ref ref) {
    return firestoreIdGenerator(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FirestoreIdGenerator value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FirestoreIdGenerator>(value),
    );
  }
}

String _$firestoreIdGeneratorHash() =>
    r'9583d06f28e5224671981087513006a2a8d625de';
