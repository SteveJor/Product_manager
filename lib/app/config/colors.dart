import 'package:flutter/material.dart';

/// Couleurs de l'application basées sur la charte Toké
class ColorsApp {
  // --- Couleurs primaires (Bleu du logo)
  static const Color primary = Color(0xFF004AAD); // Bleu principal
  static const Color primaryLight = Color(0xFF5E8DFB); // Variante claire
  static const Color primaryDark = Color(0xFF002D7A); // Variante foncée

  // --- Couleurs secondaires (Jaune du logo)
  static const Color secondary = Color(0xFFFFDE59); // Jaune principal
  static const Color secondaryLight = Color(0xFFFFE98C); // Jaune clair
  static const Color secondaryDark = Color(0xFFC7A600); // Jaune foncé

  // --- Couleur d’accent (utilisée pour attirer l’attention)
  static const Color accent = Color(0xFFFF8800); // Jaune-orangé
  static const Color accentLight = Color(0xFFFFF3C7);
  static const Color accentDark = Color(0xFFB37300);

  // --- Couleurs de surface et background
  static const Color surface = Color(0xFFFFFFFF); // Blanc pur
  static const Color surfaceDark = Color(0xFFF8F9FA); // Fond alternatif
  static const Color surfaceVariant = Color(0xFFE9ECEF);
  static const Color background = Color(0xFFFFFFFF); // Fond blanc
  static const Color backgroundDark = Color(0xFF121212); // Dark mode

  // --- Couleurs de texte
  static const Color textPrimary = Color(0xFF212529); // Texte principal
  static const Color textSecondary = Color(0xFF6C757D); // Texte secondaire
  static const Color textTertiary = Color(0xFFADB5BD); // Texte désactivé
  static const Color textOnPrimary = Color(0xFFFFFFFF); // Texte sur bleu
  static const Color textOnSecondary = Color(0xFF004AAD); // Texte sur jaune

  // --- Couleurs d’état
  static const Color success = Color(0xFF28A745);
  static const Color successLight = Color(0xFFD1FAE5);
  static const Color error = Color(0xFFDC3545);
  static const Color errorLight = Color(0xFFFEE2E2);
  static const Color warning = Color(0xFFFF8800);
  static const Color warningLight = Color(0xFFFEF3C7);
  static const Color info = Color(0xFF17A2B8);
  static const Color infoLight = Color(0xFFDBEAFE);

  // --- Couleurs de bordure
  static const Color border = Color(0xFFDEE2E6);
  static const Color borderDark = Color(0xFFE9ECEF);

  // --- Couleurs d’ombres
  static const Color shadow = Color(0x1A000000);
  static const Color shadowDark = Color(0x33000000);

  // --- Gradients
  static LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primary.withOpacity(0.6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static LinearGradient sucessGradient = LinearGradient(
    colors: [success, success.withOpacity(0.6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static LinearGradient infoGradient = LinearGradient(
    colors: [info, info.withOpacity(0.6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static LinearGradient errorGradient = LinearGradient(
    colors: [error, error.withOpacity(0.6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient secondaryGradient = LinearGradient(
    colors: [warning.withOpacity(0.6), accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient backgroundGradient = LinearGradient(
    colors: [surface, surfaceDark],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  static LinearGradient grayGradient = LinearGradient(
    colors: [border, border.withOpacity(0.6)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
