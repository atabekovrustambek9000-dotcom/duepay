import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/constants/app_colors.dart';

class AllNotificationShimmer extends StatelessWidget {
  const AllNotificationShimmer({super.key, this.itemCount = 8});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.primary.withValues(alpha: 0.38),
      highlightColor: AppColors.white.withValues(alpha: 0.8),
      child: Container(
        color: AppColors.primary.withValues(alpha: 0.01),
        child: ListView.separated(
          padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 18.h),
          itemCount: itemCount,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (_, _) => SizedBox(height: 18.h),
          itemBuilder: (_, _) => Container(
            padding: EdgeInsets.all(15.r),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _box(width: 36.w, height: 36.h, radius: 10.r),
                SizedBox(width: 11.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _box(
                              width: double.infinity,
                              height: 15.h,
                              radius: 8.r,
                            ),
                          ),
                          SizedBox(width: 10.w),
                          _box(width: 62.w, height: 12.h, radius: 8.r),
                        ],
                      ),
                      SizedBox(height: 7.h),
                      _box(
                        width: double.infinity,
                        height: 12.h,
                        radius: 7.r,
                      ),
                      SizedBox(height: 5.h),
                      _box(width: 170.w, height: 12.h, radius: 7.r),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _box({double? width, required double height, double radius = 8}) {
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
