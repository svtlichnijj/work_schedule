import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/features/client/data/dtos/client_contact_dto.dart';
import 'package:work_schedule/src/features/client/data/dtos/client_dto.dart';
import 'package:work_schedule/src/features/client/data/mappers/client_direct_mapper.dart';
import 'package:work_schedule/src/features/client/domain/entities/client.dart';
import 'package:work_schedule/src/features/client/domain/entities/client_contact.dart';

void main() {
  const mapper = ClientDirectMapper();

  test('null contacts stay null, an empty list stays empty', () {
    expect(mapper.toEntity(const ClientDto(id: 1, name: 'A')).contacts, isNull);
    expect(mapper.toEntity(const ClientDto(id: 1, name: 'A', contacts: [])).contacts, isEmpty);
    expect(mapper.toDto(const Client(id: 1, name: 'A')).contacts, isNull);
  });

  test('an unknown contact type falls back to other', () {
    final client = mapper.toEntity(
      const ClientDto(
        id: 1,
        name: 'A',
        contacts: [ClientContactDto(type: 'icq', value: '1')],
      ),
    );

    expect(client.contacts!.single.type, ClientContactType.other);
  });

  test('roundtrip keeps every field', () {
    final client = Client(
      id: 3,
      name: 'Olena',
      surname: 'P',
      phoneNumber: '501234567',
      notes: 'n',
      isActive: false,
      contacts: const [ClientContact(type: ClientContactType.telegram, value: '@o')],
      deletedAt: DateTime.fromMillisecondsSinceEpoch(1700000000000),
    );

    expect(mapper.toEntity(mapper.toDto(client)), client);
  });
}
