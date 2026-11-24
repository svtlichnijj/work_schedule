import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:work_schedule/src/bridge/riverpod/core_providers.dart';
import 'package:work_schedule/src/core/data/factory/enums/backend.dart';
import 'package:work_schedule/src/features/client/data/data_source/client_cfs_collection.dart';
import 'package:work_schedule/src/features/client/data/data_source/client_firestore_data_source.dart';
import 'package:work_schedule/src/features/client/data/data_source/client_sqflite_data_source.dart';
import 'package:work_schedule/src/features/client/data/mappers/client_direct_mapper.dart';
import 'package:work_schedule/src/features/client/data/mappers/client_mapper.dart';
import 'package:work_schedule/src/features/client/data/repository_impl/client_repository_impl.dart';
import 'package:work_schedule/src/features/client/domain/entities/client.dart';
import 'package:work_schedule/src/features/client/domain/repositories/client_repository.dart';

part 'client_providers.g.dart';

@Riverpod(keepAlive: true)
ClientRepository clientRepository(Ref ref) {
  const ClientMapper mapper = ClientDirectMapper();

  return switch (ref.watch(backendProvider)) {
    Backend.sqflite => ClientRepositoryImpl(ClientSqfliteDataSource(ref.watch(sqliteConnectionProvider)), mapper),
    Backend.firestore => ClientRepositoryImpl(
      ClientFirestoreDataSource(ClientCfsCollection(ids: ref.watch(firestoreIdGeneratorProvider))),
      mapper,
    ),
  };
}

@riverpod
Future<Client> clientById(Ref ref, int id, {bool withContacts = false}) =>
    ref.watch(clientRepositoryProvider).getById(id, withContacts: withContacts);
