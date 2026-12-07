import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/features/event/data/data_source/appointment_sqflite_data_source.dart';
import 'package:work_schedule/src/features/event/data/dtos/appointment_dto.dart';
import 'package:work_schedule/src/features/event/data/schemas/appointment_data_module.dart';
import 'package:work_schedule/src/features/event/data/schemas/appointment_schema.dart';

import '../../support/event_builders.dart';
import '../../support/test_database.dart';

void main() {
  initSqfliteForTests();

  late InMemorySqfliteProvider sqflite;
  late AppointmentSqfliteDataSource source;

  setUp(() async {
    // заодно перевіряє, що демо-записи (v3) проходять FK
    sqflite = await openTestDatabase([AppointmentDataModule()]);
    await sqflite.db.delete(AppointmentSchema.tableName);
    source = AppointmentSqfliteDataSource(sqflite);
  });
  tearDown(() => sqflite.close());

  AppointmentDto dto({
    int id = -1,
    required DateTime start,
    required DateTime end,
    int employeeId = 1,
    String status = 'scheduled',
  }) => AppointmentDto(
    id: id,
    employeeId: employeeId,
    serviceId: 1,
    clientId: 1,
    roomId: 1,
    startMs: start.millisecondsSinceEpoch,
    endMs: end.millisecondsSinceEpoch,
    status: status,
  );

  Future<List<int>> find(
    DateTime from,
    DateTime to, {
    int? employeeId,
    bool includeCancelled = false,
    bool withDeleted = false,
  }) async => (await source.fetchInRange(
    fromMs: from.millisecondsSinceEpoch,
    toMs: to.millisecondsSinceEpoch,
    employeeId: employeeId,
    includeCancelled: includeCancelled,
    withDeleted: withDeleted,
  )).map((d) => d.id).toList();

  test('returns appointments overlapping the range; boundaries are exclusive', () async {
    await source.insert(dto(start: t(8), end: t(9, 30))); // закінчується до вікна
    final running = await source.insert(dto(start: t(9), end: t(10, 30))); // почався раніше, ще триває
    final inside = await source.insert(dto(start: t(10, 30), end: t(11)));
    final crossing = await source.insert(dto(start: t(11, 30), end: t(13))); // закінчується після вікна
    await source.insert(dto(start: t(12), end: t(13))); // починається рівно в кінці вікна
    await source.insert(dto(start: t(8), end: t(10))); // закінчується рівно на початку вікна

    expect(await find(t(10), t(12)), [running, inside, crossing]); // у порядку початку
  });

  test('filters by employee', () async {
    final first = await source.insert(dto(start: t(10), end: t(11), employeeId: 1));
    await source.insert(dto(start: t(10), end: t(11), employeeId: 2));

    expect(await find(t(0), t(23), employeeId: 1), [first]);
  });

  test('cancelled appointments are hidden unless requested', () async {
    final id = await source.insert(dto(start: t(10), end: t(11), status: 'cancelled'));

    expect(await find(t(0), t(23)), isEmpty);
    expect(await find(t(0), t(23), includeCancelled: true), [id]);
  });

  test('soft-deleted appointments are hidden; update does not undo the deletion', () async {
    final id = await source.insert(dto(start: t(10), end: t(11)));
    await source.softDelete(id);

    await source.update(dto(id: id, start: t(10), end: t(11))); // deletedAt: null у DTO

    expect(await find(t(0), t(23)), isEmpty);
    expect(await find(t(0), t(23), withDeleted: true), [id]);
  });
}
