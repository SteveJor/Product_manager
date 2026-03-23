import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app/config/colors.dart';

class BottomActionButton extends StatelessWidget {
  final String label;
  final String iconUrl;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool canPress;
  final Color? color;

  const BottomActionButton({
    Key? key,
    required this.label,
    required this.iconUrl,
    required this.onPressed,
    required this.isLoading,
    required this.canPress,
    this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: ColorsApp.surface,
        boxShadow: [
          BoxShadow(
            color: ColorsApp.surfaceVariant,
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.only(top: 10.0, bottom: 20),
      child: SizedBox(
        width: double.minPositive,
        height: double.infinity,
        child: TextButton(
          style: TextButton.styleFrom(
            backgroundColor: ColorsApp.surface,
            foregroundColor: canPress
                ? ColorsApp.primary
                : ColorsApp.textSecondary,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            disabledBackgroundColor: ColorsApp.surface,
          ),
          onPressed: !canPress
              ? null
              : isLoading
              ? null
              : onPressed,
          child: isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      ColorsApp.primary,
                    ),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      iconUrl,
                      width: 25,
                      height: 25,
                      color: canPress
                          ? color ?? ColorsApp.primary
                          : ColorsApp.textTertiary,
                    ),
                    const SizedBox(width: 15),
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: canPress
                            ? color ?? ColorsApp.primary
                            : ColorsApp.textTertiary,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
