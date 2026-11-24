import 'package:work_schedule/src/features/client/data/dtos/client_dto.dart';
import 'package:work_schedule/src/features/client/domain/entities/client.dart';

abstract interface class ClientMapper {
  Client toEntity(ClientDto dto);
  ClientDto toDto(Client entity);
}
