import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:work_schedule/src/app/app_data_modules.dart';
import 'package:work_schedule/src/app/app_router.dart';
import 'package:work_schedule/src/bridge/riverpod/riverpod_scope.dart';
import 'package:work_schedule/src/core/data/factory/data_layer.dart';
import 'package:work_schedule/src/core/presentation/navigation/data_layer_scope.dart';
import 'package:work_schedule/src/core/presentation/pages/splash_loading_page.dart';

void main() {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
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
    _initDataLayer = DataLayer.init(modules: appDataModules);
    WidgetsBinding.instance.addPostFrameCallback((_) => FlutterNativeSplash.remove());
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
            child: RiverpodScope(child: const MainApp()),
          );
        } else {
          return const MaterialApp(debugShowCheckedModeBanner: false, home: SplashLoadingPage());
        }
      },
    );
  }
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      routerConfig: ref.watch(appRouterProvider),
      // debugShowCheckedModeBanner: false,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: [const Locale('uk', 'UA'), const Locale('en', 'US'), const Locale('en', 'GB')],
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.brown,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            foregroundColor: WidgetStatePropertyAll<Color>(Theme.of(context).colorScheme.inversePrimary),
            backgroundColor: const WidgetStatePropertyAll<Color>(Colors.brown),
          ),
        ),
        tabBarTheme: const TabBarThemeData(labelColor: Colors.brown),
      ),
    );
  }
}
