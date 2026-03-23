import 'package:flutter/material.dart';

Color applyOpacity(Color baseColor, [int percentage = 100]) {
  assert(
    percentage >= 0 && percentage <= 100,
    'Le pourcentage doit être entre 0 et 100',
  );

  int alpha = ((percentage / 100) * 255).round();

  return baseColor.withAlpha(alpha);
}
