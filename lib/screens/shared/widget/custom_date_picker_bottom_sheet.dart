import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../app/config/colors.dart';
import '../../../util/helpers/app_date.dart';

class CustomDatePickerBottomSheet extends StatefulWidget {
  final String label;
  final DateTime? initialDate;
  final bool? onBack;
  final void Function(DateTime selectedDate) onConfirm;

  const CustomDatePickerBottomSheet({
    Key? key,
    this.initialDate,
    this.onBack,
    required this.label,
    required this.onConfirm,
  }) : super(key: key);

  @override
  State<CustomDatePickerBottomSheet> createState() =>
      _CustomDatePickerBottomSheetState();
}

class _CustomDatePickerBottomSheetState
    extends State<CustomDatePickerBottomSheet> {
  late int selectedDay;
  late int selectedMonth;
  late int selectedYear;

  late FixedExtentScrollController dayController;
  late FixedExtentScrollController monthController;
  late FixedExtentScrollController yearController;

  late List<int> years;
  late List<int> months;

  @override
  void initState() {
    super.initState();

    init();
  }

  void init() {
    final currentYear = DateTime.now().year;
    years = widget.onBack != null && !widget.onBack!
        ? List.generate(100, (i) => currentYear + i)
        : List.generate(100, (i) => currentYear - i);
    months = List.generate(12, (i) => i + 1);

    DateTime referenceDate = widget.initialDate ?? DateTime.now();

    selectedDay = referenceDate.day;
    selectedMonth = referenceDate.month;
    selectedYear = referenceDate.year;

    dayController = FixedExtentScrollController(initialItem: selectedDay - 1);
    monthController = FixedExtentScrollController(
      initialItem: selectedMonth - 1,
    );
    yearController = FixedExtentScrollController(
      initialItem: years.indexOf(selectedYear),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedPadding(
      duration: const Duration(milliseconds: 200),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: EdgeInsets.all(15.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.label,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    DateTime newDate = DateTime(
                      selectedYear,
                      selectedMonth,
                      selectedDay,
                    );
                    widget.onConfirm(newDate);
                    Navigator.pop(context);
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    child: Text(
                      "Ok",
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: ColorsApp.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20.h),

            /// PICKERS
            Row(
              children: [
                /// JOUR
                Expanded(
                  child: Column(
                    children: [
                      Text("Jour", style: TextStyle(fontSize: 16.sp)),
                      SizedBox(height: 10.h),
                      SizedBox(
                        height: 120.h,
                        child: ListWheelScrollView.useDelegate(
                          controller: dayController,
                          itemExtent: 40,
                          magnification: 1.1,
                          useMagnifier: true,
                          perspective: 0.004,
                          physics: const FixedExtentScrollPhysics(),
                          onSelectedItemChanged: (index) {
                            selectedDay = index + 1;
                            setState(() {});
                          },
                          childDelegate: ListWheelChildBuilderDelegate(
                            builder: (_, index) {
                              final day = index + 1;
                              final isSelected = day == selectedDay;
                              return Center(
                                child: Text(
                                  "$day",
                                  style: TextStyle(
                                    fontSize: isSelected ? 18.sp : 16.sp,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                    color: isSelected
                                        ? ColorsApp.primary
                                        : ColorsApp.textSecondary,
                                  ),
                                ),
                              );
                            },
                            childCount: DateTime(
                              selectedYear,
                              selectedMonth + 1,
                              0,
                            ).day,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                /// MOIS
                Expanded(
                  child: Column(
                    children: [
                      Text("Mois", style: TextStyle(fontSize: 16.sp)),
                      SizedBox(height: 10.h),
                      SizedBox(
                        height: 120.h,
                        child: ListWheelScrollView.useDelegate(
                          controller: monthController,
                          itemExtent: 40,
                          magnification: 1.1,
                          useMagnifier: true,
                          perspective: 0.004,
                          physics: const FixedExtentScrollPhysics(),
                          onSelectedItemChanged: (index) {
                            selectedMonth = months[index];

                            if (selectedDay >
                                DateTime(
                                  selectedYear,
                                  selectedMonth + 1,
                                  0,
                                ).day) {
                              selectedDay = DateTime(
                                selectedYear,
                                selectedMonth + 1,
                                0,
                              ).day;
                              dayController.jumpToItem(selectedDay - 1);
                            }
                            setState(() {});
                          },
                          childDelegate: ListWheelChildBuilderDelegate(
                            builder: (_, index) {
                              final month = months[index];
                              final isSelected = month == selectedMonth;
                              return Center(
                                child: Text(
                                  AppDate.monthFull(
                                    DateTime(2025, month, 1),
                                    'fr',
                                  ),
                                  style: TextStyle(
                                    fontSize: isSelected ? 18.sp : 16.sp,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                    color: isSelected
                                        ? ColorsApp.primary
                                        : ColorsApp.textSecondary,
                                  ),
                                ),
                              );
                            },
                            childCount: months.length,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                /// ANNÉE
                Expanded(
                  child: Column(
                    children: [
                      Text("Année", style: TextStyle(fontSize: 16.sp)),
                      SizedBox(height: 10.h),
                      SizedBox(
                        height: 120.h,
                        child: ListWheelScrollView.useDelegate(
                          controller: yearController,
                          itemExtent: 40,
                          magnification: 1.1,
                          useMagnifier: true,
                          perspective: 0.004,
                          physics: const FixedExtentScrollPhysics(),
                          onSelectedItemChanged: (index) {
                            selectedYear = years[index];
                            setState(() {});
                          },
                          childDelegate: ListWheelChildBuilderDelegate(
                            builder: (_, index) {
                              final year = years[index];
                              final isSelected = year == selectedYear;
                              return Center(
                                child: Text(
                                  "$year",
                                  style: TextStyle(
                                    fontSize: isSelected ? 18.sp : 16.sp,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                    color: isSelected
                                        ? ColorsApp.primary
                                        : ColorsApp.textSecondary,
                                  ),
                                ),
                              );
                            },
                            childCount: years.length,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
          ],
        ),
      ),
    );
  }
}
