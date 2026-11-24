import 'package:work_schedule/src/features/client/domain/entities/client.dart';
import 'package:work_schedule/src/features/client/domain/filters/client_filter.dart';

abstract interface class ClientRepository {
  Future<List<Client>> getAll({ClientFilter filter = const ClientFilter(), bool withContacts = false});
  Future<Client> getById(int id, {bool withContacts = false});
  Future<int> create(Client client);
  Future<Client> update(Client client);
  Future<void> softDelete(int id);
  Future<void> restore(int id);
  Future<void> delete(int id);
}
