import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/core/data/dtos/dtos.dart';
import 'package:work_schedule/src/core/data/dtos/service_dto.dart';
import 'package:work_schedule/src/core/data/mappers/service_direct_mapper.dart';
import 'package:work_schedule/src/core/domain/entities/service.dart';

void main() {
  final mapper = ServiceDirectMapper();

  test('toEntity: id <= 0 means new, duration is stored in seconds', () {
    final s = mapper.toEntity(ServiceDto(id: -1, name: 'Hour', duration: 3600, deletedAt: null));

    expect(s.id, isNull);
    expect(s.duration, const Duration(hours: 1));
    expect(s.deletedAt, isNull);
  });

  test('toDto: a new service gets the "for creating" id', () {
    final dto = mapper.toDto(const Service(name: 'Half-hour', duration: Duration(minutes: 30)));

    expect(dto.id, Dtos.idForCreating);
    expect(dto.duration, 1800);
  });

  test('deletedAt survives a roundtrip', () {
    final deleted = DateTime.fromMillisecondsSinceEpoch(1700000000000);
    final back = mapper.toEntity(
      mapper.toDto(Service(id: 2, name: 'X', duration: const Duration(minutes: 5), deletedAt: deleted)),
    );

    expect(back.deletedAt, deleted);
  });
}
