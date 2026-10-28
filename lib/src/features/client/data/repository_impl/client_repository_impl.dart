import 'package:work_schedule/src/core/domain/validation/validation_exception.dart';
import 'package:work_schedule/src/features/client/data/data_source/client_data_source.dart';
import 'package:work_schedule/src/features/client/data/mappers/client_mapper.dart';
import 'package:work_schedule/src/features/client/domain/entities/client.dart';
import 'package:work_schedule/src/features/client/domain/filters/client_filter.dart';
import 'package:work_schedule/src/features/client/domain/repositories/client_repository.dart';
import 'package:work_schedule/src/features/client/domain/validation/client_validator.dart';

class ClientRepositoryImpl implements ClientRepository {
  final ClientDataSource _source;
  final ClientMapper _mapper;

  const ClientRepositoryImpl(this._source, this._mapper);

  @override
  Future<List<Client>> getAll({ClientFilter filter = const ClientFilter(), bool withContacts = false}) async {
    final list = await _source.fetchAll(
      onlyActive: filter.onlyActive,
      withDeleted: filter.withDeleted,
      withContacts: withContacts,
    );
    return list.map(_mapper.toEntity).toList();
  }

  @override
  Future<Client> getById(int id, {bool withContacts = false}) async =>
      _mapper.toEntity(await _source.fetchById(id, withContacts: withContacts));

  @override
  Future<int> create(Client client) {
    if (!client.isNew) {
      throw ArgumentError.value(client.id, 'client.id', 'Client is already saved');
    }

    _guard(client);

    return _source.insert(_mapper.toDto(client));
  }

  @override
  Future<Client> update(Client client) async {
    if (client.isNew) {
      throw ArgumentError.value(client.id, 'client.id', 'Cannot update unsaved Client');
    }

    _guard(client);
    await _source.update(_mapper.toDto(client));

    return client;
  }

  @override
  Future<void> softDelete(int id) => _source.softDelete(id);

  @override
  Future<void> restore(int id) async => await _source.restore(id);

  @override
  Future<void> delete(int id) async => await _source.delete(id);

  void _guard(Client client) {
    final errors = ClientValidator.validate(client);

    if (errors.isNotEmpty) {
      throw ValidationException(errors);
    }
  }
}
