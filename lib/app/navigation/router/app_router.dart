import 'package:flutter/material.dart';

import '../../../screens/splash/splash_sreen.dart';
import '../routes.dart';

class AppRouter {
  /// To generate route
  static Route<dynamic> onGenerateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case Routes.splashScreen:
        return MaterialPageRoute<void>(
          builder: (_) {
            return const Splash();
          },
        );
      default:
        throw const FormatException('Route not found');
    }
  }

  /// mainApp
  static GlobalKey<NavigatorState> mainApp = GlobalKey();

  /// storeApp
  static GlobalKey<NavigatorState> storeApp = GlobalKey();

  static Route createRoute(Widget route) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => route,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0); // depuis la droite
        const end = Offset.zero; // position finale
        const curve = Curves.ease;

        var tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));
        var offsetAnimation = animation.drive(tween);

        return SlideTransition(position: offsetAnimation, child: child);
      },
    );
  }
}
