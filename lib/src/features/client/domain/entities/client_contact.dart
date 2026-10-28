import 'package:freezed_annotation/freezed_annotation.dart';

part 'client_contact.freezed.dart';

enum ClientContactType { email, telegram, instagram, viber, whatsapp, facebook, other }

@freezed
sealed class ClientContact with _$ClientContact {
  const factory ClientContact({required ClientContactType type, required String value}) = _ClientContact;
}
