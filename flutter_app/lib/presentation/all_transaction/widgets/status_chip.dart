import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../utils/constants/app_colors.dart';
import '../model/transaciton_status_item.dart';

class StatusChip extends StatelessWidget {
  final TransactionStatusItem item;
  final bool isSelected;
  final VoidCallback onTap;

  const StatusChip({
    super.key,
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: Get.width / 2 - 30.w,
        height: 49.h,
        decoration: BoxDecoration(
          color: isSelected ? item.color : AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected ? item.color : AppColors.transparent,
          ),
        ),
        child: Center(
          child: Text(
            item.label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected
                  ? AppColors.textPrimary
                  : AppColors.profileTextColor,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
