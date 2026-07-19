import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/constants/app_colors.dart';

class KycHistoryShimmer extends StatelessWidget {
  const KycHistoryShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.primary.withValues(alpha: 0.38),
      highlightColor: AppColors.white.withValues(alpha: 0.8),
      child: ListView.separated(
        itemCount: 14,
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 30.h),
        separatorBuilder: (_, _) => SizedBox(height: 20.h),
        itemBuilder: (BuildContext context, int index) {
          return Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              color: AppColors.primary.withValues(alpha: 0.33),
            ),
            child: Row(
              children: [
                Container(
                  height: 24.h,
                  width: 24.w,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _box(height: 18.h, width: 100.w, radius: 6.r),
                ),
                SizedBox(width: 12.w),
                _box(height: 32.h, width: 90.w, radius: 20.r),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _box({double? width, required double height, double radius = 8}) {
    return Container(
      width: width ?? double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
