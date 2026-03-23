import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:logging_flutter/logging_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:timezone/data/latest_all.dart' as tz;

import 'app/app.dart';
import 'app/config/colors.dart';
import 'debug/app_bloc_observer.dart';

Future<void> mainShared() async {
  // Binding déjà fait dans main.dart, mais idempotent donc safe
  WidgetsFlutterBinding.ensureInitialized();
  // Init storage
  final storageDirectory = await getApplicationDocumentsDirectory();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory(storageDirectory.path),
  );

  // Erreurs Flutter
  FlutterError.onError = (FlutterErrorDetails details) {
    Flogger.e('Flutter Error: ${details.exception}', stackTrace: details.stack);
    if (kDebugMode) FlutterError.presentError(details);
  };

  // Erreurs natives
  PlatformDispatcher.instance.onError = (error, stack) {
    Flogger.e('Platform Error: $error', stackTrace: stack);
    return true;
  };

  // Orientation portrait
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Style UI
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      systemStatusBarContrastEnforced: true,
      statusBarColor: ColorsApp.surfaceDark,
      systemNavigationBarColor: ColorsApp.surfaceDark,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  // Fuseaux horaires
  await configureLocalTimeZone();

  // Observateur BLoC
  if (kDebugMode) {
    Bloc.observer = AppBlocObserver();
  }

  // 👉 ici plus de runZonedGuarded, juste runApp
  runApp(MyApp(connectivity: Connectivity()));
}

Future<void> configureLocalTimeZone() async {
  try {
    tz.initializeTimeZones();
    Flogger.i('Fuseaux horaires initialisés avec succès');
  } catch (e, stackTrace) {
    Flogger.e('Erreur fuseaux horaires: $e', stackTrace: stackTrace);
  }
}
