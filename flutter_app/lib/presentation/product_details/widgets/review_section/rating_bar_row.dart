import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../utils/constants/app_colors.dart';

class RatingBarRow extends StatelessWidget {
  final int star;
  final double value;

  const RatingBarRow({super.key, required this.star, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        children: [
          Text(
            '$star',
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.black,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(width: 4.w),
          Icon(Icons.star_rounded, size: 16.sp, color: AppColors.warning),
          SizedBox(width: 8.w),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: value,
                minHeight: 7.h,
                backgroundColor: AppColors.reviewProgress.withValues(
                  alpha: 0.12,
                ),
                valueColor: const AlwaysStoppedAnimation(
                  AppColors.reviewProgress,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
