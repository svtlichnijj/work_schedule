// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(clientRepository)
final clientRepositoryProvider = ClientRepositoryProvider._();

final class ClientRepositoryProvider
    extends
        $FunctionalProvider<
          ClientRepository,
          ClientRepository,
          ClientRepository
        >
    with $Provider<ClientRepository> {
  ClientRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clientRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clientRepositoryHash();

  @$internal
  @override
  $ProviderElement<ClientRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ClientRepository create(Ref ref) {
    return clientRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ClientRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ClientRepository>(value),
    );
  }
}

String _$clientRepositoryHash() => r'05eb77dd02527d78c6a9abd638e2d3ece9dbe180';

@ProviderFor(clientById)
final clientByIdProvider = ClientByIdFamily._();

final class ClientByIdProvider
    extends $FunctionalProvider<AsyncValue<Client>, Client, FutureOr<Client>>
    with $FutureModifier<Client>, $FutureProvider<Client> {
  ClientByIdProvider._({
    required ClientByIdFamily super.from,
    required (int, {bool withContacts}) super.argument,
  }) : super(
         retry: null,
         name: r'clientByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$clientByIdHash();

  @override
  String toString() {
    return r'clientByIdProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<Client> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Client> create(Ref ref) {
    final argument = this.argument as (int, {bool withContacts});
    return clientById(ref, argument.$1, withContacts: argument.withContacts);
  }

  @override
  bool operator ==(Object other) {
    return other is ClientByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$clientByIdHash() => r'69c196cfda772db8657412df7b1ca9dad155eee2';

final class ClientByIdFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<Client>,
          (int, {bool withContacts})
        > {
  ClientByIdFamily._()
    : super(
        retry: null,
        name: r'clientByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ClientByIdProvider call(int id, {bool withContacts = false}) =>
      ClientByIdProvider._(
        argument: (id, withContacts: withContacts),
        from: this,
      );

  @override
  String toString() => r'clientByIdProvider';
}
