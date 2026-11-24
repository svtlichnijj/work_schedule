import 'package:work_schedule/src/features/client/data/data_source/client_cfs_collection.dart';
import 'package:work_schedule/src/features/client/data/data_source/client_data_source.dart';
import 'package:work_schedule/src/features/client/data/dtos/client_dto.dart';
import 'package:work_schedule/src/features/client/data/schemas/client_field_firebase.dart';

class ClientFirestoreDataSource implements ClientDataSource {
  final ClientCfsCollection _collection;

  const ClientFirestoreDataSource(this._collection);

  @override
  Future<List<ClientDto>> fetchAll({
    bool onlyActive = true,
    bool withDeleted = false,
    bool withContacts = false,
  }) async {
    final list = await _collection.fetchAll(onlyActive: onlyActive, withDeleted: withDeleted);
    return list.map(withContacts ? ClientDto.fromMapWithContacts : ClientDto.fromMap).toList();
  }

  @override
  Future<ClientDto> fetchById(int id, {bool withContacts = false}) async {
    final map = await _collection.fetchById(id);
    return withContacts ? ClientDto.fromMapWithContacts(map) : ClientDto.fromMap(map);
  }

  @override
  Future<int> insert(ClientDto dto) => _collection.insert(dto.toMapWithContacts()..remove(ClientFieldFirestore.id.key));

  @override
  Future<void> update(ClientDto dto) => _collection.update(
    dto.id,
    dto.toMapWithContacts()
      ..remove(ClientFieldFirestore.id.key)
      ..remove(ClientFieldFirestore.deletedAt.key),
  );

  @override
  Future<void> softDelete(int id) => _collection.softDelete(id);

  @override
  Future<void> restore(int id) => _collection.restore(id);

  @override
  Future<void> delete(int id) => _collection.delete(id);
}
