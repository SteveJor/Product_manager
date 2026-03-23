import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/config/colors.dart';
import '../../../../screens/shared/widget/card_shimmer.dart';

class ListLoadingWidget extends StatelessWidget {
  const ListLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
        children: [
          for (var i = 0; i < 3; i++) ...[
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                boxShadow: [
                  BoxShadow(
                    color: ColorsApp.surfaceVariant,
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: CardShimmer(color: ColorsApp.border, height: 120),
            ),
            SizedBox(height: 15),
          ],
        ],
      ),
    );
  }
}
