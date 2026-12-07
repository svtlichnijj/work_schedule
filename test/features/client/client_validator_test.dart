import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/features/client/domain/entities/client.dart';
import 'package:work_schedule/src/features/client/domain/entities/client_contact.dart';
import 'package:work_schedule/src/features/client/domain/validation/client_validator.dart';

void main() {
  group('name', () {
    test('required', () {
      expect(ClientValidator.name(null), ClientValidator.nameRequired);
      expect(ClientValidator.name('   '), ClientValidator.nameRequired);
    });

    test('max length', () {
      expect(ClientValidator.name('a' * 50), isNull);
      expect(ClientValidator.name('a' * 51), ClientValidator.nameTooLong);
    });
  });

  group('phoneNumber (optional, digits only, 5-15)', () {
    test('empty is fine', () {
      expect(ClientValidator.phoneNumber(null), isNull);
      expect(ClientValidator.phoneNumber('  '), isNull);
    });

    test('valid', () => expect(ClientValidator.phoneNumber('0501234567'), isNull)); // початковий нуль зберігається

    test('invalid', () {
      for (final bad in ['1234', '1' * 16, '12a45', '+380501234567']) {
        expect(ClientValidator.phoneNumber(bad), ClientValidator.phoneInvalid, reason: bad);
      }
    });
  });

  group('contacts', () {
    test('email must contain @', () {
      expect(ClientValidator.contactValue(ClientContactType.email, 'a.com'), ClientValidator.emailInvalid);
      expect(ClientValidator.contactValue(ClientContactType.email, 'a@b.com'), isNull);
    });

    test('value is required', () {
      expect(ClientValidator.contactValue(ClientContactType.telegram, ' '), ClientValidator.contactValueRequired);
    });

    test('not loaded (null) is not validated', () => expect(ClientValidator.contacts(null), isNull));

    test('too many', () {
      final many = List.generate(11, (i) => ClientContact(type: ClientContactType.other, value: '$i'));

      expect(ClientValidator.contacts(many), ClientValidator.tooManyContacts);
    });
  });

  test('validate collects every error', () {
    final errors = ClientValidator.validate(const Client(name: '', phoneNumber: '12'));

    expect(errors, [ClientValidator.nameRequired, ClientValidator.phoneInvalid]);
  });
}
