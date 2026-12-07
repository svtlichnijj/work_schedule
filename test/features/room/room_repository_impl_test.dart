import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/features/room/data/data_source/room_data_source.dart';
import 'package:work_schedule/src/features/room/data/dtos/room_dto.dart';
import 'package:work_schedule/src/features/room/data/repository_impl/room_repository_impl.dart';
import 'package:work_schedule/src/features/room/domain/entities/room.dart';

class _RecordingDataSource implements RoomDataSource {
  final List<String> calls = [];

  // решта членів інтерфейсу (додай, якщо там є ще, наприклад watchAll)
  @override
  Future<List<RoomDto>> fetchAll({bool withOccupied = false, bool withDeleted = false}) => throw UnimplementedError();

  @override
  Future<RoomDto> fetchById(int id) => throw UnimplementedError();

  @override
  Future<int> insert(RoomDto dto) => throw UnimplementedError();

  @override
  Future<void> update(RoomDto dto) => throw UnimplementedError();

  @override
  Future<void> softDelete(int id) async => calls.add('softDelete:$id');

  @override
  Future<void> restore(int id) async => calls.add('restore:$id');

  @override
  Future<void> delete(int id) async => calls.add('delete:$id');
}

void main() {
  late _RecordingDataSource source;
  late RoomRepositoryImpl repository;

  setUp(() {
    source = _RecordingDataSource();
    repository = RoomRepositoryImpl(source);
  });

  test('restore restores, it does not delete for good (regression)', () async {
    await repository.restore(5);

    expect(source.calls, ['restore:5']);
  });

  test('create rejects an already saved room', () async {
    await expectLater(() => repository.create(Room(id: 3, name: 'A')), throwsA(isA<ArgumentError>()));
  });
}
