import 'package:work_schedule/src/core/data/providers/sqflite/abstract_sqflite_provider.dart';

class DatabaseRegistry {
  static AbstractSqfliteProvider? _instance;

  static void register(AbstractSqfliteProvider provider) {
    _instance = provider;
  }

  static AbstractSqfliteProvider get instance {
    assert(_instance != null, 'AbstractSqfliteProvider is not registered in DatabaseRegistry');
    return _instance!;
  }
}
