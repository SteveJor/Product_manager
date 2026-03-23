import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../../app/navigation/router/app_router.dart';
import '../data/authentication/repository/authentication_repository.dart';
import '../util/dependancies.dart';
import 'config/theme.dart';
import 'internet_connection/cubit/internet_connection_cubit.dart';
import 'l10n/app_localizations.dart';
import 'l10n/bloc/language_bloc.dart';
import 'navigation/routes.dart';

class MyApp extends StatelessWidget {
  ///
  const MyApp({required this.connectivity, Key? key}) : super(key: key);
  final Connectivity connectivity;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        /// 1. LanguageBloc - Gestion de la langue
        BlocProvider(
          lazy: false,
          create: (_) => LanguageBloc(LanguageState.initial()),
        ),

        /// 2. InternetConnectionCubit - Gestion de la connectivité
        BlocProvider(
          lazy: false,
          create: (_) => InternetConnectionCubit(connectivity: connectivity),
        ),
        // BlocProvider(
        //   create: (_) => AuthenticationBloc(getIt<AuthenticationRepository>()),
        // ),
      ],
      child: App(appRouter: AppRouter()),
    );
  }
}

class App extends StatefulWidget {
  const App({Key? key, required this.appRouter}) : super(key: key);

  final AppRouter appRouter;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  void initState() {
    super.initState();

    // Configuration de la barre de navigation et status bar en mode clair
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        // Navigation Bar (barre du bas Android)
        systemNavigationBarColor: Colors.white, // Fond blanc
        systemNavigationBarIconBrightness: Brightness.dark, // Icônes noires
        systemNavigationBarDividerColor:
            Colors.transparent, // Pas de ligne de séparation
        // Status Bar (barre du haut)
        statusBarColor: Colors.transparent, // Transparent pour effet immersif
        statusBarIconBrightness: Brightness.dark, // Icônes noires
        statusBarBrightness: Brightness.light, // Pour iOS
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageBloc, LanguageState>(
      builder: (context, state) {
        return MaterialApp(
          locale: state.locale,
          debugShowCheckedModeBanner: false,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppThemeData.lightThemeData,
          themeMode: ThemeMode.system,
          initialRoute: Routes.splashScreen, // Route initiale = splash screen
          onGenerateRoute: AppRouter.onGenerateRoute,
        );
      },
    );
  }
}

///
class RestartWidget extends StatefulWidget {
  ///
  const RestartWidget({Key? key, required this.child}) : super(key: key);

  ///
  final Widget child;

  ///
  static void restartApp(BuildContext context) {
    context.findAncestorStateOfType<_RestartWidgetState>()!.restartApp();
  }

  @override
  State<RestartWidget> createState() => _RestartWidgetState();
}

///
class _RestartWidgetState extends State<RestartWidget> {
  Key key = UniqueKey();

  void restartApp() {
    setState(() {
      key = UniqueKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    return KeyedSubtree(key: key, child: widget.child);
  }
}
