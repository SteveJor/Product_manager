import 'package:flutter/material.dart';

import '../../../app/config/colors.dart';

class CustomToggleButton extends StatelessWidget {
  final bool isSwitched;
  final LinearGradient? bgColor;
  final VoidCallback onToggle;

  const CustomToggleButton({
    Key? key,
    required this.isSwitched,
    this.bgColor,
    required this.onToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggle,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Container(
          height: 25,
          width: 70,
          decoration: BoxDecoration(
            gradient: isSwitched
                ? ColorsApp.sucessGradient
                : bgColor ?? ColorsApp.errorGradient,
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            boxShadow: [
              BoxShadow(
                color: ColorsApp.surfaceVariant,
                spreadRadius: 1,
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.only(
              left: isSwitched ? 40 : 3,
              right: isSwitched ? 3 : 40,
              top: 2.5,
              bottom: 2.5,
            ),
            child: Container(
              height: 25,
              width: 20,
              decoration: BoxDecoration(
                color: ColorsApp.surfaceDark,
                borderRadius: const BorderRadius.all(Radius.circular(10)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
