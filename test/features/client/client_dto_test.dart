import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/features/client/data/dtos/client_contact_dto.dart';
import 'package:work_schedule/src/features/client/data/dtos/client_dto.dart';
import 'package:work_schedule/src/features/client/data/schemas/client_field_sqflite.dart';

void main() {
  Map<String, Object?> row({Object? isActive = 1, int id = 7}) => {
    ClientFieldSqflite.id.key: id,
    ClientFieldSqflite.name.key: 'Olena',
    ClientFieldSqflite.surname.key: null,
    ClientFieldSqflite.phoneNumber.key: '501234567',
    ClientFieldSqflite.notes.key: null,
    ClientFieldSqflite.isActive.key: isActive,
    ClientFieldSqflite.deletedAt.key: null,
  };

  test('fromMap leaves contacts unloaded (null)', () {
    final dto = ClientDto.fromMap(row());

    expect(dto.contacts, isNull);
    expect(dto.phoneNumber, '501234567');
  });

  test('fromMapWithContacts reads the nested list; a missing key means "no contacts"', () {
    final withList = ClientDto.fromMapWithContacts({
      ...row(),
      ClientDto.contactsKey: [
        {'type': 'telegram', 'value': '@olena'},
      ],
    });
    final without = ClientDto.fromMapWithContacts(row());

    expect(withList.contacts!.single.value, '@olena');
    expect(without.contacts, isEmpty);
  });

  test('toMap: no id for a new client, isActive as 0/1, never contacts', () {
    final map = ClientDto(id: -1, name: 'A', isActive: false, contacts: const []).toMap();

    expect(map.containsKey(ClientFieldSqflite.id.key), isFalse);
    expect(map[ClientFieldSqflite.isActive.key], 0);
    expect(map.containsKey(ClientDto.contactsKey), isFalse);
  });

  test('toMapWithContacts adds contacts only when they were loaded', () {
    const loaded = ClientDto(
      id: 1,
      name: 'A',
      contacts: [ClientContactDto(type: 'email', value: 'a@b.c')],
    );
    const notLoaded = ClientDto(id: 1, name: 'A');

    expect(loaded.toMapWithContacts()[ClientDto.contactsKey], hasLength(1));
    expect(notLoaded.toMapWithContacts().containsKey(ClientDto.contactsKey), isFalse);
  });
}
