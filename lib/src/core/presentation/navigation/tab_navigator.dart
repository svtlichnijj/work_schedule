import 'package:flutter/material.dart';

import 'package:work_schedule/examples/flutter_calendar_view/main.dart';
import 'package:work_schedule/src/bridge/riverpod/riverpod_scope.dart';
import 'package:work_schedule/src/core/presentation/navigation/tab_item.dart';
import 'package:work_schedule/src/core/presentation/pages/assets_page.dart';
import 'package:work_schedule/src/features/event/event.dart' show EventCalendarPage;

class TabNavigator extends StatelessWidget {
  const TabNavigator({super.key, required this.navigatorKey, required this.tabItem, required this.onNavigation});
  final GlobalKey<NavigatorState> navigatorKey;
  final TabItem tabItem;
  final VoidCallback onNavigation;

  @override
  Widget build(BuildContext context) {
    final routeBuilders = _routeBuilders(context);

    final navigator = Navigator(
      key: navigatorKey,
      observers: <NavigatorObserver>[ViewNavigatorObserver(onNavigation)],
      onGenerateRoute: (RouteSettings routeSettings) => MaterialPageRoute(
        settings: routeSettings,
        builder: (BuildContext context) => routeBuilders[routeSettings.name]!(context),
      ),
    );

    return switch (tabItem) {
      TabItem.calendar => RiverpodScope(child: navigator),
      _ => navigator,
    };
  }

  Map<String, WidgetBuilder> _routeBuilders(BuildContext context) {
    return {
      '/': (context) => tabItem == TabItem.assets
          ? const AssetsPage()
          : tabItem == TabItem.calendar
          ? const EventCalendarPage()
          : const MyApp2(),
    };
  }
}

class ViewNavigatorObserver extends NavigatorObserver {
  final VoidCallback onNavigation;

  ViewNavigatorObserver(this.onNavigation);

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    onNavigation();
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    onNavigation();
  }
}

/**
    Варіант 1: scope над Navigator          Варіант 2: scope всередині маршруту '/'

    TabNavigator                            TabNavigator
    └ RiverpodScope                         └ Navigator
    └ Navigator                             └ Overlay
    └ Overlay                               ├ Route '/'  → RiverpodScope → CalendarPage  ✅
    ├ Route '/'   → CalendarPage ✅      └ Route push → ClientFormPage                ❌
    └ Route push  → ClientFormPage ✅
 */
