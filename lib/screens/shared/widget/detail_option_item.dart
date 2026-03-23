import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../app/config/colors.dart';

class DetailOptionItem extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final void Function(
    String,
    TextEditingController,
    TextInputType,
    String? Function(String?)?,
  )
  onTap;
  final TextInputType type;
  final String? Function(String?)? validator;
  final bool hasError;
  final String? phonePrefix;
  final bool? isEditable;
  final String icon;

  const DetailOptionItem({
    super.key,
    required this.label,
    required this.controller,
    required this.onTap,
    required this.type,
    this.validator,
    this.hasError = false,
    this.phonePrefix,
    this.isEditable,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onTap(label, controller, type, validator),
      splashColor: ColorsApp.primary.withOpacity(0.1),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SvgPicture.asset(
              icon,
              color: ColorsApp.primary.withOpacity(0.8),
              height: 30,
            ),
            SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  color: ColorsApp.textPrimary,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (phonePrefix != null && phonePrefix!.isNotEmpty)
                    Text(
                      phonePrefix!,
                      style: TextStyle(fontSize: 16, color: ColorsApp.primary),
                    ),
                  Flexible(
                    child: Text(
                      label == "Pays & Monnaie" || label == "Pays"
                          ? controller.text.toUpperCase()
                          : controller.text,
                      style: TextStyle(fontSize: 16),
                      textAlign: TextAlign.end,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  isEditable != null
                      ? Container()
                      : Icon(
                          Icons.arrow_forward_ios,
                          size: 18,
                          color: ColorsApp.textPrimary.withOpacity(0.7),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
