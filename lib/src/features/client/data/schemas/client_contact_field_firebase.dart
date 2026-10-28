import 'package:work_schedule/src/features/client/data/schemas/client_contact_field.dart';

enum ClientContactFieldFirestore {
  id(ClientContactField.id, 'id'),
  type(ClientContactField.type, 'type'),
  value(ClientContactField.value, 'value');

  final ClientContactField base;
  final String key;

  const ClientContactFieldFirestore(this.base, this.key);
}
