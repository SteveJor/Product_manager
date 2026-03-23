// Created by Jospin MAMBOU on 02/05/2023, 20:01
// Email websafe21@gmail.com
// Copyright (c) 2023, All rights reserved
// Last modified 02/05/2023, 20:01

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../app/config/colors.dart';

final Uri _url = Uri.parse('https://imediatis.net');

class Footer extends StatelessWidget {
  const Footer({Key? key, this.isPrimary = false, this.colorText})
    : super(key: key);
  final bool isPrimary;
  final Color? colorText;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: (MediaQuery.of(context).size.height * .08.r),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              children: [
                Text(
                  'From',
                  style: TextStyle(
                    fontWeight: FontWeight.w300,
                    fontSize: 14.r,
                    color: ColorsApp.primary,
                  ),
                ),
                Text(
                  'IMEDIATIS',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14.r,
                    color: ColorsApp.primary,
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
