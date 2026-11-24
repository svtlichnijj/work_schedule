import 'package:work_schedule/src/features/client/data/schemas/client_field.dart';

enum ClientFieldFirestore {
  id(ClientField.id, 'id'),
  name(ClientField.name, 'name'),
  surname(ClientField.surname, 'surname'),
  isActive(ClientField.isActive, 'is_active'),
  phoneNumber(ClientField.phoneNumber, 'phone_number'),
  notes(ClientField.notes, 'notes'),
  contacts(ClientField.contacts, 'contacts'),
  deletedAt(ClientField.deletedAt, 'deleted_at');

  final ClientField base;
  final String key;

  const ClientFieldFirestore(this.base, this.key);
}
