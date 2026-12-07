import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/features/client/domain/entities/client.dart';

void main() {
  group('fullName', () {
    test('name only', () => expect(const Client(name: 'Olena').fullName, 'Olena'));
    test('name and surname', () => expect(const Client(name: 'Olena', surname: 'Pchilka').fullName, 'Olena Pchilka'));
    test('empty surname is ignored', () => expect(const Client(name: 'Olena', surname: '').fullName, 'Olena'));
  });
}
