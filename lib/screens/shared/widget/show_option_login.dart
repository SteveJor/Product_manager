import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app/config/colors.dart';

class ShowOptionLogin extends StatelessWidget {
  final VoidCallback onPressed;
  final bool onOtherOptions;
  const ShowOptionLogin({
    Key? key,
    required this.onPressed,
    this.onOtherOptions = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(color: ColorsApp.surface),
      padding: const EdgeInsets.only(top: 10.0, bottom: 20),
      child: SizedBox(
        width: double.minPositive,
        height: double.infinity,
        child: TextButton(
          style: TextButton.styleFrom(
            backgroundColor: ColorsApp.surface,
            foregroundColor: ColorsApp.primary,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            disabledBackgroundColor: ColorsApp.surface,
          ),
          onPressed: onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    onOtherOptions ? "Moins options" : "Autres options",
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  AnimatedRotation(
                    duration: const Duration(milliseconds: 300),
                    turns: onOtherOptions ? 0.5 : 0,
                    child: Icon(Icons.keyboard_arrow_down, size: 25.sp),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
