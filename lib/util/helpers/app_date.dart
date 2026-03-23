// Created by Jospin MAMBOU on 15/12/2022, 10:13
// Email websafe21@gmail.com
// Copyright (c) 2022. All rights reserved.
// Last modified 15/12/2022, 10:10

import 'package:intl/intl.dart';

/// Format date
class AppDate {
  /// Format date for the server
  /// E.g: 2022-05-30 04:05:00
  static String dateTime(DateTime dateTime) =>
      DateFormat('yyyy-MM-dd HH:mm:ss').format(dateTime);

  /// Format date day month year hour minute in letter
  /// E.g: 04 sept. 2022 14:01
  static String dateTimeLetter(DateTime dateTime, String language) =>
      DateFormat.yMMMd(language).add_jm().format(dateTime);

  /// Format date day month year hour minute in letter
  /// E.g: 14:01
  static String hour(DateTime dateTime, String language) =>
      DateFormat.Hm(language).format(dateTime);

  static String hourSecond(DateTime dateTime, String language) =>
      DateFormat.Hms(language).format(dateTime);

  /// Format date day letter day month year hour minute in letter
  /// E.g: lun. 04 sept. 2022 14:01
  static String dateTimeWithDay(DateTime dateTime, String language) =>
      DateFormat.yMMMEd(language).add_jm().format(dateTime);

  /// Format date dayletter day month year hour minute in letter
  /// E.g: 04 sept. 2022
  static String dateTimeWithoutTime(DateTime dateTime, String language) =>
      DateFormat.yMMMd(language).format(dateTime);

  static String dateDto(DateTime dateTime) =>
      DateFormat('yyyy-MM-dd').format(dateTime);

  static DateTime? tryParseServer(String? date) {
    if (date == null || date.isEmpty) return null;
    try {
      return DateTime.tryParse(date)?.toLocal(); // UTC → local
    } catch (_) {
      return null;
    }
  }

  /// Ex: "Lundi 14 Octobre 2025"
  static String dayFull(DateTime dateTime, String language) {
    final raw = DateFormat('EEEE d MMMM y', language).format(dateTime);
    List<String> parts = raw.split(' ');

    parts[0] = parts[0].substring(0, 1).toUpperCase() + parts[0].substring(1);
    parts[2] = parts[2].substring(0, 1).toUpperCase() + parts[2].substring(1);

    return parts.join(' ');
  }

  /// Ex: "Octobre 2025"
  static String monthYear(DateTime dateTime, String language) {
    final raw = DateFormat('MMMM y', language).format(dateTime);

    List<String> parts = raw.split(' ');

    parts[0] = parts[0].substring(0, 1).toUpperCase() + parts[0].substring(1);

    return parts.join(' ');
  }

  /// Ex: "Octobre"
  static String monthFull(DateTime dateTime, String language) {
    final raw = DateFormat('MMMM', language).format(dateTime);
    List<String> parts = raw.split(' ');

    parts[0] = parts[0].substring(0, 1).toUpperCase() + parts[0].substring(1);

    return parts.join(' ');
  }

  String dayName(DateTime date, {String locale = 'en', bool short = false}) {
    final pattern = short ? 'EEE' : 'EEEE';
    return DateFormat(pattern, locale).format(date);
  }
}
