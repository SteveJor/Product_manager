// Created by Jospin MAMBOU on 05/06/2023, 13:01
// Email websafe21@gmail.com
// Copyright (c) 2023, All rights reserved
// Last modified 05/06/2023, 13:01

extension DateTimeExtension on DateTime {
  bool isLeapYear() =>
      (year % 4 == 0) && ((year % 100 != 0) || (year % 400 == 0));

  int getNumberDayOfMonths() {
    final months = [
      31,
      isLeapYear() ? 29 : 28,
      31,
      30,
      31,
      30,
      31,
      31,
      30,
      31,
      30,
      31,
    ];
    return months[month - 1];
  }
}
