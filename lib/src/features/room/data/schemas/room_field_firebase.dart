import 'package:work_schedule/src/features/room/data/schemas/room_field.dart';

enum RoomFieldFirestore {
  id(RoomField.id, 'id'),
  name(RoomField.name, 'name'),
  capacity(RoomField.capacity, 'capacity'),
  isAvailable(RoomField.isAvailable, 'is_available'),
  deletedAt(RoomField.deletedAt, 'deleted_at');

  final RoomField base;
  final String key;

  const RoomFieldFirestore(this.base, this.key);
}
