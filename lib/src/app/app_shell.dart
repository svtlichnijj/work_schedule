import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';

class AppShell extends StatefulWidget {
  final StatefulNavigationShell navigationShell;

  const AppShell({super.key, required this.navigationShell});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell>
    with SingleTickerProviderStateMixin {
  late final AnimationController _bar;
  GoRouterDelegate? _delegate;

  @override
  void initState() {
    super.initState();
    _bar = AnimationController(
      vsync: this,
      duration: kThemeAnimationDuration,
      value: 1,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final delegate = GoRouter.of(context).routerDelegate;
    if (identical(delegate, _delegate)) return;

    _delegate?.removeListener(_showBar);
    _delegate = delegate;
    delegate.addListener(_showBar);
  }

  void _showBar() => _bar.forward();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: NotificationListener<ScrollNotification>(
          onNotification: _onScroll,
          child: widget.navigationShell,
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  bool _onScroll(ScrollNotification notification) {
    if (notification.depth == 0 &&
        notification is UserScrollNotification &&
        notification.metrics.axis == Axis.vertical) {
      switch (notification.direction) {
        case ScrollDirection.forward:
          _bar.forward();
        case ScrollDirection.reverse:
          _bar.reverse();
        case ScrollDirection.idle:
          break;
      }
    }

    return false;
  }

  Widget _buildBottomBar() {
    final shell = widget.navigationShell;

    return ClipRect(
      child: SizeTransition(
        sizeFactor: _bar,
        alignment: Alignment.topCenter,
        child: BottomNavigationBar(
          currentIndex: shell.currentIndex,
          onTap: (index) => shell.goBranch(
            index,
            initialLocation: index == shell.currentIndex,
          ),
          items: const [
            BottomNavigationBarItem(
              label: 'Assets',
              icon: Icon(Icons.web_asset),
            ),
            BottomNavigationBarItem(
              label: 'Calendar',
              icon: Icon(Icons.calendar_month),
            ),
            BottomNavigationBarItem(
              label: 'Calendars',
              icon: Icon(Icons.calendar_view_month),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _delegate?.removeListener(_showBar);
    _bar.dispose();
    super.dispose();
  }
}
