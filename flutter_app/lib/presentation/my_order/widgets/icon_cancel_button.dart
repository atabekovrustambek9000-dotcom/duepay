import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/constants/app_colors.dart';

class IconCancelButton extends StatelessWidget {
  const IconCancelButton({super.key, this.onTap});
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 36.h,
        width: 36.h,
        decoration: BoxDecoration(
          color: AppColors.error.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Icon(Icons.close, color: Color(0xFFFF4D4F), size: 24.sp),
      ),
    );
  }
}
