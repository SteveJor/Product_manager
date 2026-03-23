import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/config/colors.dart';

class CountAttendanceBottomBar extends StatelessWidget {
  final VoidCallback onCount;
  final int selectedCount;

  const CountAttendanceBottomBar({
    super.key,
    required this.onCount,
    required this.selectedCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      decoration: BoxDecoration(
        color: ColorsApp.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 0,
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(5.0),
        child: _actionButton(
          label: "Comptabiliser",
          color: ColorsApp.infoGradient,
          icon: "assets/icons/badge.svg",
          onPressed: onCount,
        ),
      ),
    );
  }

  Widget _actionButton({
    required String label,
    required LinearGradient color,
    required String icon,
    VoidCallback? onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 120,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          gradient: color.withOpacity(0.9),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: ColorsApp.border, width: 2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                color: ColorsApp.surface,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 5),
            SvgPicture.asset(icon, width: 22, color: ColorsApp.surface),
          ],
        ),
      ),
    );
  }
}
