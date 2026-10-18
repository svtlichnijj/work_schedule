import 'package:freezed_annotation/freezed_annotation.dart';

part 'room.freezed.dart';

@freezed
sealed class Room with _$Room {
  static const int newId = -1;

  factory Room({
    @Default(Room.newId) int id,
    required String name,
    @Default(1) int capacity,
    @Default(true) bool isAvailable,
    @Default(null) DateTime? deletedAt,
  }) = _Room;

  const Room._();

  bool get isNew => id <= 0;
  bool get isDeleted => deletedAt != null;
}
