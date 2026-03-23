// import 'package:flutter/material.dart';
//
// import '../../../app/config/colors.dart';
//
// enum RichTextStyle {
//   darkNormal,
//   darkBold,
//   darkPrimary,
// }
//
// class ReplaceItem {
//   ReplaceItem({required this.value, required this.richTextStyle});
//
//   final String value;
//   final RichTextStyle richTextStyle;
//
//   @override
//   String toString() {
//     return 'ReplaceItem{value: $value, richTextStyle: $richTextStyle}';
//   }
// }
//
// class RichTextWidget {
//   const RichTextWidget();
//
//   static List<InlineSpan> parseText(
//       String text, Map<String, ReplaceItem> replacements) {
//     final List<InlineSpan> children = [];
//
//     int currentIndex = 0;
//
//     replacements.forEach((key, value) {
//       final int index = text.indexOf(key, currentIndex);
//       if (index != -1) {
//         // Add plain text before the replacement
//         if (index > currentIndex) {
//           children.add(TextSpan(text: text.substring(currentIndex, index)));
//         }
//         // Add the replacement with the appropriate style
//         children.add(
//           TextSpan(
//             text: value.value,
//             style: getStyle(value.richTextStyle),
//           ),
//         );
//         currentIndex = index + key.length;
//       }
//     });
//     if (currentIndex < text.length) {
//       children.add(TextSpan(
//         text: text.substring(currentIndex),
//       ));
//     }
//
//     return children;
//   }
//
//   static TextStyle getStyle(RichTextStyle richTextStyle) {
//     switch (richTextStyle) {
//       case RichTextStyle.darkNormal:
//         return const TextStyle();
//
//       case RichTextStyle.darkBold:
//         return const TextStyle(fontWeight: FontWeight.bold);
//
//       case RichTextStyle.darkPrimary:
//         return const TextStyle(
//             fontWeight: FontWeight.bold, color: ColorsApp.accent);
//     }
//   }
// }
