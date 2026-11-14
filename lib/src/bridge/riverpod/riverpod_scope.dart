import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:work_schedule/src/bridge/riverpod/core_providers.dart';
import 'package:work_schedule/src/core/presentation/navigation/data_layer_scope.dart';

class RiverpodScope extends StatelessWidget {
  const RiverpodScope({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dataLayer = DataLayerScope.of(context);

    return ProviderScope(overrides: [dataLayerProvider.overrideWithValue(dataLayer)], child: child);
  }
}
