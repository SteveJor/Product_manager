import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class SmartDeviceBox extends StatelessWidget {
  final String DeviceName;
  final String DevicePath;
  final bool PowerStatus;
  void Function(bool)? onChanged;

  SmartDeviceBox({
    super.key,
    required this.DeviceName,
    required this.DevicePath,
    required this.PowerStatus,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        decoration: BoxDecoration(
          color: !PowerStatus
              ? Color.fromARGB(255, 213, 216, 213)
              : Color.fromARGB(255, 12, 14, 12),
          borderRadius: BorderRadius.circular(9),
        ),
        padding: EdgeInsets.symmetric(vertical: 18),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(
              Icons.tonality_rounded,
              size: 70,
              color: !PowerStatus
                  ? Color.fromARGB(255, 7, 8, 7)
                  : Color.fromARGB(255, 255, 255, 255),
            ),
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Text(
                      DeviceName,
                      style: TextStyle(
                        fontSize: 20,
                        color: !PowerStatus
                            ? Color.fromARGB(255, 7, 8, 7)
                            : Color.fromARGB(255, 255, 255, 255),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Transform.rotate(
                  angle: pi / 2,
                  child: CupertinoSwitch(
                    value: PowerStatus,
                    onChanged: onChanged,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
