import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/constants/app_colors.dart';

class AllProviderShimmer extends StatelessWidget {
  const AllProviderShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.primary.withValues(alpha: 0.38),
      highlightColor: AppColors.white.withValues(alpha: 0.8),
      child: Container(
        color: AppColors.primary.withValues(alpha: 0.01),
        child: ListView.separated(
          padding: EdgeInsets.all(18.w),
          itemCount: 18,
          separatorBuilder: (_, _) => SizedBox(height: 14.h),
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (_, _) => Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.h),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                _box(width: 36.w, height: 36.h, radius: 100.r),
                SizedBox(width: 8.w),
                Expanded(
                  child: _box(height: 14.h, radius: 6.r),
                ),
                SizedBox(width: 12.w),
                _box(width: 74.w, height: 18.h, radius: 8.r),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _box({double? width, required double height, required double radius}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
