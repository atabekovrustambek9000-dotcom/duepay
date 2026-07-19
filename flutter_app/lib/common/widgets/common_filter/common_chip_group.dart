import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../utils/constants/app_colors.dart';

class CommonChipGroup extends StatelessWidget {
  const CommonChipGroup({
    super.key,
    required this.items,
    required this.selected,
  });

  final List<String> items;
  final RxString selected;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Wrap(
        spacing: 12.w,
        runSpacing: 12.h,
        children: items.map((item) {
          final isSelected = selected.value == item;
          return GestureDetector(
            onTap: () => selected.value = item,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.chipBgColor
                    : AppColors.transparent,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.disableColor,
                ),
              ),
              child: Text(
                item,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
