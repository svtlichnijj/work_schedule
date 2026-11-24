import 'package:work_schedule/src/core/data/data_sources/mixins/deleted_at_decoders.dart';
import 'package:work_schedule/src/features/room/data/schemas/room_field_sqflite.dart';
import 'package:work_schedule/src/features/room/domain/entities/room.dart';

class RoomDto {
  final int id;
  final String name;
  final int capacity;
  final bool isAvailable;
  final int? deletedAt;

  const RoomDto({required this.id, required this.name, this.capacity = 1, this.isAvailable = true, this.deletedAt});

  bool get isNew => id <= 0;

  factory RoomDto.fromMap(Map<String, dynamic> map) => RoomDto(
    id: (map[RoomFieldSqflite.id.key] as num).toInt(),
    name: map[RoomFieldSqflite.name.key] as String,
    capacity: map[RoomFieldSqflite.capacity.key] ?? 1,
    isAvailable: map[RoomFieldSqflite.isAvailable.key] == 1,
    deletedAt: parseDeletedAt(map[RoomFieldSqflite.deletedAt.key])?.millisecondsSinceEpoch,
  );

  Map<String, dynamic> toMap() => {
    if (!isNew) RoomFieldSqflite.id.key: id,
    RoomFieldSqflite.name.key: name,
    RoomFieldSqflite.capacity.key: capacity,
    RoomFieldSqflite.isAvailable.key: isAvailable ? 1 : 0,
    RoomFieldSqflite.deletedAt.key: deletedAt,
  };

  static Room toEntity(RoomDto r) => Room(
    id: r.id,
    name: r.name,
    capacity: r.capacity,
    isAvailable: r.isAvailable,
    deletedAt: parseDeletedAt(r.deletedAt),
    // deletedAt: deletedAt == null ? null : DateTime.fromMillisecondsSinceEpoch(deletedAt!),
  );

  static List<Room> toEntityList(List<RoomDto> rooms) => List.generate(rooms.length, (i) => toEntity(rooms[i]));

  factory RoomDto.fromEntity(Room r) => RoomDto(
    id: r.id,
    name: r.name,
    capacity: r.capacity,
    isAvailable: r.isAvailable,
    deletedAt: r.deletedAt?.millisecondsSinceEpoch,
  );
}
