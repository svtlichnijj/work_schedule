import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:work_schedule/src/app/app_routes.dart';

class AppNotFoundPage extends StatelessWidget {
  final String location;

  const AppNotFoundPage({super.key, required this.location});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page not found')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(location),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go(AppRoutes.assets),
              child: const Text('Go home'),
            ),
          ],
        ),
      ),
    );
  }
}
