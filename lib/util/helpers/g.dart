import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/config/environment.dart';
import '../dependancies.dart';

class G {
  final List<String> _frUnits = [
    '',
    'un',
    'deux',
    'trois',
    'quatre',
    'cinq',
    'six',
    'sept',
    'huit',
    'neuf',
  ];
  final List<String> _frTens = [
    '',
    'dix',
    'vingt',
    'trente',
    'quarante',
    'cinquante',
    'soixante',
    'soixante-dix',
    'quatre-vingt',
    'quatre-vingt-dix',
  ];

  final List<String> _enUnits = [
    '',
    'one',
    'two',
    'three',
    'four',
    'five',
    'six',
    'seven',
    'eight',
    'nine',
  ];
  final List<String> _enTens = [
    '',
    'ten',
    'twenty',
    'thirty',
    'forty',
    'fifty',
    'sixty',
    'seventy',
    'eighty',
    'ninety',
  ];

  static MaterialColor createMaterialColor(Color color) {
    List strengths = <double>[.05];
    final swatch = <int, Color>{};
    final int r = color.red, g = color.green, b = color.blue;

    for (int i = 1; i < 10; i++) {
      strengths.add(0.1 * i);
    }
    for (var strength in strengths) {
      final double ds = 0.5 - strength;
      swatch[(strength * 1000).round()] = Color.fromRGBO(
        r + ((ds < 0 ? r : (255 - r)) * ds).round(),
        g + ((ds < 0 ? g : (255 - g)) * ds).round(),
        b + ((ds < 0 ? b : (255 - b)) * ds).round(),
        1,
      );
    }
    return MaterialColor(color.value, swatch);
  }

  static Future<void> launchWhatsApp({
    required int phone,
    required String message,
  }) async {
    Uri url() {
      if (Platform.isAndroid) {
        return Uri.parse(
          'https://wa.me/$phone/?text=${Uri.encodeFull(message)}',
        ); // new line
      } else {
        return Uri.parse(
          'https://api.whatsapp.com/send?phone=$phone&text=${Uri.encodeFull(message)}',
        ); // new line
      }
    }

    if (await canLaunchUrl(url())) {
      await launchUrl(url(), mode: LaunchMode.externalApplication);
    } else {
      final Error error = ArgumentError('Could not launch ${url()}');
      throw error;
    }
  }

  static Future<void> launchUrlInBrowser({required String uri}) async {
    Uri url() {
      return Uri.parse(
        uri,
        // new line
      );
    }

    if (await canLaunchUrl(url())) {
      await launchUrl(url(), mode: LaunchMode.externalApplication);
    } else {
      final Error error = ArgumentError('Could not launch ${url()}');
      throw error;
    }
  }

  static String getPolicy(String language) {
    return 'https://${getIt<Environment>().baseUrl}/$language/landing/support.ime';
  }

  String convertNumberToWord(double number, String language) {
    /* if (language.toLowerCase() != 'en' || language.toLowerCase() != 'fr') {
      return throw Exception('unsupported language');
    }*/
    switch (language) {
      case 'en':
        {
          if (number == 0) {
            return 'zero';
          }

          int wholePart = number.truncate();
          double decimalPart = number - wholePart;
          String result = _convertToEnWord(wholePart);
          if (decimalPart > 0) {
            String decimalPartStr = decimalPart.toStringAsFixed(2).substring(2);
            result += ' point ${_convertToEnWord(int.parse(decimalPartStr))}';
          }

          return result;
        }
      case 'fr':
        {
          if (number == 0) {
            return 'zéro';
          }

          int wholePart = number.truncate();
          double decimalPart = number - wholePart;

          String result = _convertToFrWord(wholePart);
          if (decimalPart > 0) {
            String decimalPartStr = decimalPart.toStringAsFixed(2).substring(2);
            result += ' virgule ${_convertToFrWord(int.parse(decimalPartStr))}';
          }

          return result;
        }
      default:
        return '';
    }
  }

  String _convertToFrWord(int number) {
    if (number == 1000) return 'mille';
    if (number >= 1000000000) {
      return '${_convertToFrWord(number ~/ 1000000000)} milliard ${_convertToFrWord(number % 1000000000)}';
    }
    if (number >= 1000000) {
      return '${_convertToFrWord(number ~/ 1000000)} million ${_convertToFrWord(number % 1000000)}';
    }
    if (number >= 1000) {
      if (number >= 1000 && number <= 1999) {
        return 'mille ${_convertToFrWord(number % 1000)}';
      }
      return '${_convertToFrWord(number ~/ 1000)} mille ${_convertToFrWord(number % 1000)}';
    }
    if (number >= 100) {
      if (number >= 100 && number <= 199) {
        return 'cent ${_convertToFrWord(number % 100)}';
      }
      return '${_frUnits[number ~/ 100]} cent ${_convertToFrWord(number % 100)}';
    }
    if (number >= 20) {
      return '${_frTens[number ~/ 10]} ${_convertToFrWord(number % 10)}';
    }
    return _frUnits[number];
  }

  String _convertToEnWord(int number) {
    if (number >= 1000000000) {
      return '${_convertToEnWord(number ~/ 1000000000)} billion ${_convertToEnWord(number % 1000000000)}';
    }
    if (number >= 1000000) {
      return '${_convertToEnWord(number ~/ 1000000)} million ${_convertToEnWord(number % 1000000)}';
    }
    if (number >= 1000) {
      return '${_convertToEnWord(number ~/ 1000)} thousand ${_convertToEnWord(number % 1000)}';
    }
    if (number >= 100) {
      return '${_enUnits[number ~/ 100]} hundred ${_convertToEnWord(number % 100)}';
    }
    if (number >= 20) {
      return '${_enTens[number ~/ 10]} ${_convertToEnWord(number % 10)}';
    }
    return _enUnits[number];
  }

  static String encode64Url(String credential) {
    final stringToBase64Url = utf8.fuse(base64Url);
    final encoded = stringToBase64Url.encode(credential);
    return encoded;
  }

  static void loseFocus() {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  /// Renvoie la taille d'un fichier (image) en kilooctets ou mégaoctets
  static String getReadableFileSize(dynamic file) {
    int bytes;

    if (file is File) {
      bytes = file.lengthSync();
    } else if (file is XFile) {
      bytes = File(file.path).lengthSync();
    } else {
      throw ArgumentError('Le fichier doit être de type File ou XFile');
    }

    if (bytes < 1024) return "$bytes o";
    final kb = bytes / 1024;
    if (kb < 1024) return "${kb.toStringAsFixed(2)} Ko";
    final mb = kb / 1024;
    return "${mb.toStringAsFixed(2)} Mo";
  }
}
