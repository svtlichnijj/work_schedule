import 'package:work_schedule/src/features/client/data/schemas/client_contact_field_sqflite.dart';

class ClientContactDto {
  final String type;
  final String value;

  const ClientContactDto({required this.type, required this.value});

  factory ClientContactDto.fromMap(Map<String, Object?> map) => ClientContactDto(
    type: map[ClientContactFieldSqflite.type.key] as String,
    value: map[ClientContactFieldSqflite.value.key] as String,
  );

  Map<String, Object?> toMap() => {
    ClientContactFieldSqflite.type.key: type,
    ClientContactFieldSqflite.value.key: value,
  };
}
