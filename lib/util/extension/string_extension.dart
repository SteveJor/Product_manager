import 'package:flutter/material.dart';

extension StringExtension on String {
  String takeLast(int? count) {
    if (count == null || count < 0) return this;
    if (length <= count) {
      return this;
    } else {
      return substring(length - count);
    }
  }

  String get correctedOverflow => Characters(
    this,
  ).replaceAll(Characters(''), Characters('\u{200B}')).toString();

  String sanitizeHtmlText() {
    final exp = RegExp(r'<[^>]*>', multiLine: true, caseSensitive: true);

    return replaceAll(exp, '');
  }

  /// Make a string's first character uppercase
  String ucfirst() {
    if (length == 1) {
      return this[0].toUpperCase();
    }
    return this[0].toUpperCase() + substring(1);
  }

  String ucfirst2() {
    if (length == 1) {
      return this[0].toUpperCase();
    }
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }
}

extension StringNullableExtension on String? {
  bool get isNullOrEmpty => this == null || this!.isEmpty;
}
