import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../app/config/colors.dart';

class FormItem extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final void Function(
    String,
    TextEditingController,
    TextInputType,
    String? Function(String?)?,
  )
  onTap;
  final String Function()? summary;

  final TextInputType type;
  final String? Function(String?)? validator;
  final bool hasError;
  final String? phonePrefix;
  final bool? isEditable;
  final String? icon;
  const FormItem({
    super.key,
    required this.label,
    required this.controller,
    required this.onTap,
    required this.type,
    this.validator,
    this.hasError = false,
    this.phonePrefix,
    this.isEditable,
    this.summary,
    String? errorText,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (isEditable == false)
          ? null
          : () => onTap(label, controller, type, validator),
      splashColor: (isEditable == true)
          ? Colors.transparent
          : ColorsApp.primary.withOpacity(0.1),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            icon != null
                ? SvgPicture.asset(
                    icon!,
                    color: ColorsApp.primary.withOpacity(0.8),
                    height: 23,
                  )
                : SizedBox(),
            SizedBox(width: 10),
            Expanded(
              flex: 3,
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  color: (isEditable == false)
                      ? Colors.grey[500]
                      : ColorsApp.textPrimary,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (phonePrefix != null)
                    Text(
                      "$phonePrefix ",
                      style: TextStyle(
                        fontSize: 16,
                        color: ColorsApp.primary.withOpacity(0.7),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  Flexible(
                    child: Text(
                      label == "Coordonnées GPS"
                          ? summary!()
                          : label == "Pays & Monnaie" || label == "Pays"
                          ? controller.text.toUpperCase()
                          : label == "Mot de passe" ||
                                label == "Confirmer" ||
                                label == "Nouveau mot de passe"
                          ? "*" * controller.text.length
                          : controller.text,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                        fontWeight: controller.text.isEmpty
                            ? FontWeight.normal
                            : FontWeight.w500,
                      ),
                      textAlign: TextAlign.end,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  isEditable != null && !isEditable!
                      ? SizedBox()
                      : Icon(
                          hasError
                              ? Icons.error_outline_rounded
                              : Icons.arrow_forward_ios,
                          size: 18,
                          color: hasError
                              ? ColorsApp.warning.withOpacity(0.6)
                              : controller.text.isEmpty
                              ? ColorsApp.textPrimary.withOpacity(0.7)
                              : ColorsApp.success,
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
