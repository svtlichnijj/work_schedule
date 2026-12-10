import 'package:flutter_test/flutter_test.dart';

import 'package:work_schedule/src/app/app_routes.dart';

void main() {
  test('appointmentNew without params has no query', () {
    expect(AppRoutes.appointmentNew(), '/calendar/appointments/new');
  });

  test('appointmentNew encodes only given params', () {
    final uri = Uri.parse(AppRoutes.appointmentNew(start: DateTime.fromMillisecondsSinceEpoch(1000), employeeId: 3));

    expect(uri.path, '/calendar/appointments/new');
    expect(uri.queryParameters, {'start': '1000', 'employee': '3'});
  });
}