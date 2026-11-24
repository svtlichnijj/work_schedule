import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:work_schedule/src/features/client/domain/entities/client_contact.dart';

part 'client.freezed.dart';

@freezed
sealed class Client with _$Client {
  static const int newId = -1;

  const factory Client({
    @Default(Client.newId) int id,
    required String name,
    String? surname,
    @Default(true) bool isActive,
    String? phoneNumber,
    String? notes,
    List<ClientContact>? contacts,
    @Default(null) DateTime? deletedAt,
  }) = _Client;

  const Client._();

  bool get isNew => id <= 0;
  bool get isDeleted => deletedAt != null;
  String get fullName => (surname != null && surname!.isNotEmpty) ? '$name $surname' : name;
}
