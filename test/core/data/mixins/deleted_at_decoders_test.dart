import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/core/data/data_sources/mixins/deleted_at_decoders.dart';

void main() {
  final moment = DateTime.fromMillisecondsSinceEpoch(1700000000000);

  test('null stays null (record is not deleted)', () => expect(parseDeletedAt(null), isNull));
  test('DateTime passes through', () => expect(parseDeletedAt(moment), moment));
  test('int milliseconds', () => expect(parseDeletedAt(1700000000000), moment));
  test('int seconds is converted to milliseconds', () => expect(parseDeletedAt(1700000000), moment));
  test('numeric string', () => expect(parseDeletedAt('1700000000000'), moment));
  test('ISO string', () => expect(parseDeletedAt(moment.toIso8601String()), moment));
  test('garbage is ignored, not thrown', () => expect(parseDeletedAt('not a date'), isNull));
}
