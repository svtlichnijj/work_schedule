import 'package:work_schedule/src/core/data/data_sources/mixins/deleted_at_decoders.dart';
import 'package:work_schedule/src/features/client/data/dtos/client_contact_dto.dart';
import 'package:work_schedule/src/features/client/data/dtos/client_dto.dart';
import 'package:work_schedule/src/features/client/data/mappers/client_mapper.dart';
import 'package:work_schedule/src/features/client/domain/entities/client.dart';
import 'package:work_schedule/src/features/client/domain/entities/client_contact.dart';

class ClientDirectMapper implements ClientMapper {
  const ClientDirectMapper();

  @override
  Client toEntity(ClientDto d) => Client(
    id: d.id,
    name: d.name,
    surname: d.surname,
    isActive: d.isActive,
    phoneNumber: d.phoneNumber,
    notes: d.notes,
    contacts: d.contacts?.map(_contactToEntity).toList(),
    deletedAt: parseDeletedAt(d.deletedAt),
  );

  @override
  ClientDto toDto(Client c) => ClientDto(
    id: c.id,
    name: c.name,
    surname: c.surname,
    isActive: c.isActive,
    phoneNumber: c.phoneNumber,
    notes: c.notes,
    contacts: c.contacts?.map(_contactToDto).toList(),
    deletedAt: c.deletedAt?.millisecondsSinceEpoch,
  );

  ClientContact _contactToEntity(ClientContactDto d) =>
      ClientContact(type: ClientContactType.values.asNameMap()[d.type] ?? ClientContactType.other, value: d.value);

  ClientContactDto _contactToDto(ClientContact c) => ClientContactDto(type: c.type.name, value: c.value);
}
