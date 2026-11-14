import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:work_schedule/src/bridge/riverpod/core_providers.dart';
import 'package:work_schedule/src/core/data/factory/enums/backend.dart';
import 'package:work_schedule/src/features/room/data/data_source/room_cfs_collection.dart';
import 'package:work_schedule/src/features/room/data/data_source/room_firestore_data_source.dart';
import 'package:work_schedule/src/features/room/data/data_source/room_sqflite_data_source.dart';
import 'package:work_schedule/src/features/room/data/repository_impl/room_repository_impl.dart';
import 'package:work_schedule/src/features/room/domain/repositories/room_repository.dart';

part 'room_providers.g.dart';

@Riverpod(keepAlive: true)
RoomRepository roomRepository(Ref ref) {
  return switch (ref.watch(backendProvider)) {
    Backend.sqflite => RoomRepositoryImpl(RoomSqfliteDataSource(ref.watch(sqliteConnectionProvider))),
    Backend.firestore => RoomRepositoryImpl(
      RoomFirestoreDataSource(RoomCfsCollection(ids: ref.watch(firestoreIdGeneratorProvider))),
    ),
  };
}
