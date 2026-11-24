import 'package:work_schedule/src/features/client/data/schemas/client_contact_field.dart';

enum ClientContactFieldSqflite {
  id(ClientContactField.id, 'id'),
  clientId(ClientContactField.clientId, 'client_id'),
  type(ClientContactField.type, 'type'),
  value(ClientContactField.value, 'value');

  final ClientContactField base;
  final String key;
  static const String alias = 'client_contact';

  const ClientContactFieldSqflite(this.base, this.key);

  String get withAlias => '$alias.$key';
}
