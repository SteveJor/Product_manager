import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../app/config/colors.dart';

class CustomButton extends StatelessWidget {
  final Color color;
  final Color textColor;
  final String text;
  final VoidCallback onTap;

  const CustomButton({
    Key? key,
    this.color = ColorsApp.primary, // Couleur par défaut
    this.textColor = ColorsApp.surface, // Couleur du texte par défaut
    required this.text, // Texte obligatoire
    required this.onTap, // Fonction obligatoire
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context, minTextAdapt: true, splitScreenMode: true);
    return InkWell(
      onTap: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 45.r,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.bold,
              fontSize: 16.r,
            ),
          ),
        ),
      ),
    );
  }
}
