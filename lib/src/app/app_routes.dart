import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

abstract final class AppRoutes {
  static const String assets = '/assets';
  static const String calendar = '/calendar';
  static const String calendars = '/calendars';

  static const String clientNew = '/assets/clients/new';
  static String clientEdit(int id) => '/assets/clients/$id';

  static String appointmentNew({
    DateTime? start,
    int? employeeId,
    int? clientId,
    int? roomId,
  }) {
    final query = <String, String>{
      if (start != null) 'start': '${start.millisecondsSinceEpoch}',
      if (employeeId != null) 'employee': '$employeeId',
      if (clientId != null) 'client': '$clientId',
      if (roomId != null) 'room': '$roomId',
    };

    return Uri(
      path: '/calendar/appointments/new',
      queryParameters: query.isEmpty ? null : query,
    ).toString();
  }

  static String appointmentEdit(int id) => '/calendar/appointments/$id';
}

extension GoRouterStateX on GoRouterState {
  int? intPathParam(String name) => int.tryParse(pathParameters[name] ?? '');

  int? intQueryParam(String name) =>
      int.tryParse(uri.queryParameters[name] ?? '');
}

extension AppNavigationX on BuildContext {
  void popOrGo(String fallback) {
    final router = GoRouter.of(this);

    if (router.canPop()) {
      router.pop();
    } else {
      router.go(fallback);
    }
  }
}
