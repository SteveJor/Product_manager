import 'package:flutter/material.dart';

Route<T> buildAnimatedRoute<T>({
  required Widget page,
  Duration duration = const Duration(milliseconds: 300),
  Curve curve = Curves.ease,
  Offset beginOffset = const Offset(1.0, 0.0),
}) {
  return PageRouteBuilder<T>(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final slideTween = Tween(
        begin: beginOffset,
        end: Offset.zero,
      ).chain(CurveTween(curve: curve));
      final fadeTween = Tween(begin: 0.0, end: 1.0);

      return SlideTransition(
        position: animation.drive(slideTween),
        child: FadeTransition(
          opacity: animation.drive(fadeTween),
          child: child,
        ),
      );
    },
    transitionDuration: duration,
  );
}
