import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/features/client/data/schemas/client_field_firebase.dart';
import 'package:work_schedule/src/features/client/data/schemas/client_field_sqflite.dart';

void main() {
  test('Sqflite and Firestore keys are identical', () {
    for (final f in ClientFieldSqflite.values) {
      final other = ClientFieldFirestore.values.firstWhere((x) => x.base == f.base);

      expect(other.key, f.key, reason: '${f.base}');
    }
  });
}
