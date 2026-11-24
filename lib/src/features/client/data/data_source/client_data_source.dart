import 'package:work_schedule/src/features/client/data/dtos/client_dto.dart';

abstract class ClientDataSource {
  Future<List<ClientDto>> fetchAll({bool onlyActive = true, bool withDeleted = false, bool withContacts = false});
  Future<ClientDto> fetchById(int id, {bool withContacts = false});
  Future<int> insert(ClientDto dto);
  Future<void> update(ClientDto dto);
  Future<void> softDelete(int id);
  Future<void> restore(int id);
  Future<void> delete(int id);
}
