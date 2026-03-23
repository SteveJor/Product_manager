// Created by Jospin MAMBOU on 07/06/2024, 16:34
// Email websafe21@gmail.com
// Copyright (c) 2024, All rights reserved

import 'package:flutter/cupertino.dart';

class NotificationHelper {
  static Future<void> openSpecificScreen(
    BuildContext context,
    Map<String, dynamic> data,
  ) async {
    if (data.containsKey('screen')) {
      if (data['screen'] == 'subscription') {
        if (data.containsKey('decoder')) {
          try {} catch (e) {
            print(e);
          }
        }
      }
    }
  }
}
