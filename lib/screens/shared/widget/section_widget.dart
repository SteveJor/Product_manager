import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../app/config/colors.dart';
import '../../../app/navigation/router/app_router.dart';

/// Section widget
class SectionWidget extends StatelessWidget {
  final List<Widget> items;

  const SectionWidget({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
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
          child: Column(children: items),
        ),
      ],
    );
  }
}

/// Item widget
class ItemWidget extends StatelessWidget {
  final String icon;
  final String title;
  final String delete;
  final Widget page;

  const ItemWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.delete,
    required this.page,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: SvgPicture.asset(
            icon,
            color: delete == "delete"
                ? ColorsApp.error.withOpacity(0.7)
                : delete == "logout"
                ? ColorsApp.warning.withOpacity(0.7)
                : delete == "generate"
                ? ColorsApp.info.withOpacity(0.7)
                : delete == "exception"
                ? ColorsApp.primaryDark.withOpacity(0.7)
                : ColorsApp.primary.withOpacity(0.7),
          ),
          title: Text(title, style: TextStyle(fontSize: 16)),
          trailing: Row(
            mainAxisSize: MainAxisSize
                .min, // 👈 important pour éviter que la Row prenne tout l’espace
            children: [
              delete.split(",")[0] == "team"
                  ? Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        // color: ColorsApp.info.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(8),
                        gradient: ColorsApp.primaryGradient,
                      ),
                      child: Text(
                        delete.split(",")[1],
                        style: const TextStyle(
                          fontSize: 14,
                          color: ColorsApp.surface,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                  : Text(""),
              const SizedBox(width: 8),
              Icon(
                Icons.arrow_forward_ios,
                size: 18,
                color: ColorsApp.textPrimary.withOpacity(0.6),
              ),
            ],
          ),
          onTap: () {
            Navigator.of(context).push(AppRouter.createRoute(page));
          },
        ),
      ],
    );
  }
}
