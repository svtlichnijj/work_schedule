import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/features/room/data/schemas/room_field_firebase.dart';
import 'package:work_schedule/src/features/room/data/schemas/room_field_sqflite.dart';

void main() {
  test('Sqflite and Firestore keys are identical', () {
    for (final f in RoomFieldSqflite.values) {
      final other = RoomFieldFirestore.values.firstWhere((x) => x.base == f.base);

      expect(other.key, f.key, reason: '${f.base}');
    }
  });
}
