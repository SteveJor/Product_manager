import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../app/config/colors.dart';

class SectionFormWidget extends StatelessWidget {
  final String title;
  final String iconPath;
  final bool? withDetail;
  final String? detailLabel;
  final List<Widget> children;
  final void Function()? detailFunction;

  const SectionFormWidget({
    super.key,
    required this.title,
    required this.iconPath,
    required this.children,
    this.withDetail,
    this.detailLabel,
    this.detailFunction,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Header
        Padding(
          padding: EdgeInsets.symmetric(vertical: 10.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // SvgPicture.asset(
              //   iconPath,
              //   width: 22,
              //   height: 22,
              //   color: Colors.grey,
              // ),
              // SizedBox(width: 5.w),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16.sp,
                  // fontWeight: FontWeight.w500,
                  color: ColorsApp.textSecondary,
                ),
              ),

              withDetail != null && withDetail!
                  ? InkWell(
                      onTap: () => {detailFunction?.call()},
                      child: Container(
                        padding: const EdgeInsets.all(
                          5,
                        ), // espace autour de l’icône

                        child: Row(
                          children: [
                            Text(
                              detailLabel ?? "",
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                color: ColorsApp.primary.withOpacity(0.8),
                              ),
                            ),
                            SizedBox(width: 5),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: ColorsApp.primary.withOpacity(0.8),
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                    )
                  : SizedBox(),
            ],
          ),
        ),

        /// Body
        Container(
          decoration: BoxDecoration(
            // gradient: ColorsApp.backgroundGradient,
            color: ColorsApp.surface,

            borderRadius: BorderRadius.circular(10),
            border: BoxBorder.all(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: ColorsApp.surfaceVariant,
                spreadRadius: 1,
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}
