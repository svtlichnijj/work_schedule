import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/features/event/data/schemas/appointment_field_firebase.dart';
import 'package:work_schedule/src/features/event/data/schemas/appointment_field_sqflite.dart';

void main() {
  test('Sqflite and Firestore keys are identical', () {
    for (final f in AppointmentFieldSqflite.values) {
      final other = AppointmentFieldFirestore.values.firstWhere((x) => x.base == f.base);

      expect(other.key, f.key, reason: '${f.base}');
    }
  });
}
