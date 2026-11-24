import 'package:work_schedule/src/features/client/data/schemas/client_field.dart';

enum ClientFieldSqflite {
  id(ClientField.id, 'id'),
  name(ClientField.name, 'name'),
  surname(ClientField.surname, 'surname'),
  isActive(ClientField.isActive, 'is_active'),
  phoneNumber(ClientField.phoneNumber, 'phone_number'),
  notes(ClientField.notes, 'notes'),
  deletedAt(ClientField.deletedAt, 'deleted_at');

  final ClientField base;
  final String key;
  static const String alias = 'client';

  const ClientFieldSqflite(this.base, this.key);

  String get withAlias => '$alias.$key';
}
