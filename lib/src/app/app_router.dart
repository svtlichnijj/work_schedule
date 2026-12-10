import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:work_schedule/examples/flutter_calendar_view/main.dart';
import 'package:work_schedule/src/app/app_routes.dart';
import 'package:work_schedule/src/app/app_shell.dart';
import 'package:work_schedule/src/app/not_found_page.dart';
import 'package:work_schedule/src/core/presentation/pages/assets_page.dart';
import 'package:work_schedule/src/features/client/client.dart';
import 'package:work_schedule/src/features/event/event.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

  final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutes.assets,
    debugLogDiagnostics: kDebugMode,
    errorBuilder: (_, state) => AppNotFoundPage(location: state.uri.toString()),
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (_, state, shell) => AppShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.assets,
                builder: (_, state) => const AssetsPage(),
                routes: [
                  GoRoute(
                    path: 'clients/new',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, state) => const ClientFormPage(),
                  ),
                  GoRoute(
                    path: 'clients/:id',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, state) {
                      final id = state.intPathParam('id');

                      return id == null
                          ? AppNotFoundPage(location: state.uri.toString())
                          : ClientFormPage(clientId: id);
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.calendar,
                builder: (_, state) => const EventCalendarPage(),
                routes: [
                  GoRoute(
                    path: 'appointments/new',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, state) {
                      final start = state.intQueryParam('start');

                      return AppointmentFormPage(
                        start: start == null
                            ? null
                            : DateTime.fromMillisecondsSinceEpoch(start),
                        employeeId: state.intQueryParam('employee'),
                        clientId: state.intQueryParam('client'),
                        roomId: state.intQueryParam('room'),
                      );
                    },
                  ),
                  GoRoute(
                    path: 'appointments/:id',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, state) {
                      final id = state.intPathParam('id');

                      return id == null
                          ? AppNotFoundPage(location: state.uri.toString())
                          : AppointmentFormPage(appointmentId: id);
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.calendars,
                builder: (_, state) => const MyApp2(),
              ),
            ],
          ),
        ],
      ),
    ],
  );

  ref.onDispose(router.dispose);

  return router;
}
