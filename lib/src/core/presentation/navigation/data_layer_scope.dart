import 'package:flutter/widgets.dart';

import 'package:work_schedule/src/core/data/factory/data_layer.dart';

class DataLayerScope extends InheritedWidget {
  final DataLayer dataLayer;

  const DataLayerScope({super.key, required this.dataLayer, required super.child});

  static DataLayerScope? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<DataLayerScope>();
  }

  static DataLayer of(BuildContext context) {
    final scope = maybeOf(context);
    assert(scope != null, 'DataLayerScope not found in context');

    return scope!.dataLayer;
  }

  @override
  bool updateShouldNotify(DataLayerScope oldWidget) {
    return dataLayer != oldWidget.dataLayer;
  }
}
