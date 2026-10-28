import 'package:work_schedule/src/core/data/data_sources/mixins/deleted_at_decoders.dart';
import 'package:work_schedule/src/features/client/data/dtos/client_contact_dto.dart';
import 'package:work_schedule/src/features/client/data/schemas/client_field_sqflite.dart';

class ClientDto {
  final int id;
  final String name;
  final String? surname;
  final bool isActive;
  final String? phoneNumber;
  final String? notes;
  final List<ClientContactDto>? contacts;
  final int? deletedAt;

  const ClientDto({
    required this.id,
    required this.name,
    this.surname,
    this.isActive = true,
    this.phoneNumber,
    this.notes,
    this.contacts,
    this.deletedAt,
  });

  static const String contactsKey = 'contacts';
  bool get isNew => id <= 0;

  factory ClientDto.fromMap(Map<String, Object?> map) => ClientDto._read(map, withContacts: false);

  factory ClientDto.fromMapWithContacts(Map<String, Object?> map) => ClientDto._read(map, withContacts: true);

  factory ClientDto._read(Map<String, Object?> map, {required bool withContacts}) => ClientDto(
    id: (map[ClientFieldSqflite.id.key] as num).toInt(),
    name: map[ClientFieldSqflite.name.key] as String,
    surname: map[ClientFieldSqflite.surname.key] as String?,
    isActive: map[ClientFieldSqflite.isActive.key] == 1,
    phoneNumber: map[ClientFieldSqflite.phoneNumber.key] as String?,
    notes: map[ClientFieldSqflite.notes.key] as String?,
    contacts: withContacts
        ? ((map[contactsKey] as List?) ?? const [])
              .map((c) => ClientContactDto.fromMap(Map<String, Object?>.from(c as Map)))
              .toList()
        : null,
    deletedAt: parseDeletedAt(map[ClientFieldSqflite.deletedAt.key])?.millisecondsSinceEpoch,
  );

  Map<String, Object?> toMap() => {
    if (!isNew) ClientFieldSqflite.id.key: id,
    ClientFieldSqflite.name.key: name,
    ClientFieldSqflite.surname.key: surname,
    ClientFieldSqflite.isActive.key: isActive ? 1 : 0,
    ClientFieldSqflite.phoneNumber.key: phoneNumber,
    ClientFieldSqflite.notes.key: notes,
    ClientFieldSqflite.deletedAt.key: deletedAt,
  };

  Map<String, Object?> toMapWithContacts() => {
    ...toMap(),
    if (contacts case final list?) contactsKey: list.map((c) => c.toMap()).toList(),
  };
}
