import 'package:work_schedule/src/features/room/domain/entities/room.dart';

abstract final class RoomValidator {
  static const int nameMaxLength = 50;

  static const String nameRequired = 'Required field';
  static const String nameTooLong = 'Name is too long (max $nameMaxLength)';
  static const String capacityInvalid = 'Enter a number from 1';

  static const String saveFailed = 'Could not save the room';
  static const String deleteFailed = 'Could not delete the room';
  static const String restoreFailed = 'Could not restore the room';

  static String? name(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return nameRequired;
    if (v.length > nameMaxLength) return nameTooLong;
    return null;
  }

  static String? capacity(int? value) {
    if (value == null || value < 1) return capacityInvalid;
    return null;
  }

  static String? capacityFormField(String? text) => capacity(int.tryParse((text ?? '').trim()));

  static List<String> validate(Room room) => [name(room.name), capacity(room.capacity)].nonNulls.toList();

  static String describe(Object error, {required String fallback}) =>
      error is RoomValidationException ? error.toString() : '$fallback: $error';
}

class RoomValidationException implements Exception {
  final List<String> messages;

  const RoomValidationException(this.messages);

  @override
  String toString() => messages.join('\n');
}
