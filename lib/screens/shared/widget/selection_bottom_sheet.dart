import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../app/config/colors.dart';

class SelectionBottomSheet<T> extends StatefulWidget {
  final String title;
  final Map<T, String> options;
  final T? selectedValue;
  final Function(T) onSelected;

  const SelectionBottomSheet({
    Key? key,
    required this.title,
    required this.options,
    this.selectedValue,
    required this.onSelected,
  }) : super(key: key);

  @override
  State<SelectionBottomSheet<T>> createState() =>
      _SelectionBottomSheetState<T>();

  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    required Map<T, String> options,
    T? selectedValue,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SelectionBottomSheet<T>(
        title: title,
        options: options,
        selectedValue: selectedValue,
        onSelected: (value) => Navigator.pop(context, value),
      ),
    );
  }
}

class _SelectionBottomSheetState<T> extends State<SelectionBottomSheet<T>> {
  late T? _tempSelectedValue;

  @override
  void initState() {
    super.initState();
    _tempSelectedValue = widget.selectedValue;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.6,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 15),
            ...widget.options.entries.map((entry) {
              final isSelected = _tempSelectedValue == entry.key;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      setState(() => _tempSelectedValue = entry.key);
                      widget.onSelected(entry.key);
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            entry.value,
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorsApp.textPrimary,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          if (isSelected)
                            Icon(
                              Icons.check,
                              size: 24,
                              color: ColorsApp.success,
                            ),
                        ],
                      ),
                    ),
                  ),
                  const Divider(height: 1),
                ],
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
