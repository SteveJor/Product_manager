import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../app/config/colors.dart';

class CustomListSection extends StatelessWidget {
  final String title;
  final VoidCallback onAdd;
  final List<String> items;
  final void Function(int index) onEdit;
  final void Function(int index) onDelete;

  const CustomListSection({
    Key? key,
    required this.title,
    required this.onAdd,
    required this.items,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: ColorsApp.surfaceVariant,
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
              // InkWell(
              //   onTap: onAdd,
              //   child: Container(
              //     // padding: EdgeInsets.all(5),
              //     decoration: BoxDecoration(
              //       color: ColorsApp.surface,
              //       borderRadius: BorderRadius.circular(5),
              //       // boxShadow: [
              //       //   BoxShadow(
              //       //     color: ColorsApp.surfaceVariant,
              //       //     spreadRadius: 1,
              //       //     blurRadius: 10,
              //       //     offset: const Offset(0, 3),
              //       //   ),
              //       // ],
              //     ),
              //     child: Row(
              //       children: [
              //         Text(
              //           "Ajouter",
              //           style: TextStyle(
              //             color: ColorsApp.primary.withOpacity(0.9),
              //             fontSize: 14.sp,
              //             fontWeight: FontWeight.w700,
              //           ),
              //         ),
              //         SizedBox(width: 5),
              //         SvgPicture.asset(
              //           "assets/icons/add_site.svg",
              //           color: ColorsApp.primary.withOpacity(0.9),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
            ],
          ),
          SizedBox(height: 15),

          /// Liste des éléments
          Padding(
            padding: const EdgeInsets.only(left: 10.0),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              separatorBuilder: (_, __) =>
                  Divider(height: 1, color: Colors.grey[300]),
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(top: 10.h, bottom: 10.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      /// Valeur affichée
                      Text(
                        items[index],
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.black87,
                        ),
                      ),

                      /// Boutons d’action
                      Row(
                        children: [
                          InkWell(
                            onTap: () => onEdit(index),
                            child: SvgPicture.asset(
                              "assets/icons/edit.svg",
                              color: ColorsApp.primary.withOpacity(0.9),
                            ),
                          ),
                          SizedBox(width: 15.h),
                          InkWell(
                            onTap: () => onDelete(index),
                            child: SvgPicture.asset(
                              "assets/icons/delete.svg",
                              color: ColorsApp.error.withOpacity(0.9),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
