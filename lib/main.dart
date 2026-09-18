import 'package:flutter/material.dart';
import 'package:work_schedule/src/core/data/factory/data_layer.dart';
import 'package:work_schedule/src/core/presentation/navigation/navigation.dart';
import 'package:work_schedule/src/core/presentation/navigation/data_layer_scope.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AppBootstrapper());
}

class AppBootstrapper extends StatefulWidget {
  const AppBootstrapper({super.key});

  @override
  State<AppBootstrapper> createState() => _AppBootstrapperState();
}

class _AppBootstrapperState extends State<AppBootstrapper> {
  late final Future<DataLayer> _initDataLayer;

  @override
  void initState() {
    super.initState();
    _initDataLayer = DataLayer.init();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _initDataLayer,
      builder: (BuildContext context, AsyncSnapshot<DataLayer> snapshot) {
        if (snapshot.hasError) {
          return MaterialApp(
            home: Scaffold(body: Center(child: Text('Initialization Error: ${snapshot.error.toString()}'))),
          );
        } else if (snapshot.hasData) {
          return DataLayerScope(
            dataLayer: snapshot.data!,
            child: const MainApp(),
          );
        } else {
          return const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Scaffold(body: Center(child: CircularProgressIndicator())),
          );
        }
      },
    );
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // debugShowCheckedModeBanner: false,
      home: Navigation(),
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.brown,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            foregroundColor: WidgetStatePropertyAll<Color>(Theme.of(context).colorScheme.inversePrimary),
            backgroundColor: const WidgetStatePropertyAll<Color>(Colors.brown),
          ),
        ),
        tabBarTheme: const TabBarThemeData(
          labelColor: Colors.brown,
        ),
      ),
    );
  }
}
