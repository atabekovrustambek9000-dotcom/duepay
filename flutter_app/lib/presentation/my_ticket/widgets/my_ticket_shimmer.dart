import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/constants/app_colors.dart';

class MyTicketShimmer extends StatelessWidget {
  const MyTicketShimmer({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.primary.withValues(alpha: 0.38),
      highlightColor: AppColors.white.withValues(alpha: 0.8),
      child: Container(
        color: AppColors.primary.withValues(alpha: 0.01),
        child: ListView.separated(
          padding: EdgeInsets.all(18.w),
          itemCount: itemCount,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (_, _) => SizedBox(height: 20.h),
          itemBuilder: (_, _) => Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    color: AppColors.white.withValues(alpha: 0.2),
                  ),
                  child: Row(
                    children: [
                      _box(width: 72.w, height: 24.h, radius: 20.r),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _box(width: 120.w, height: 12.h, radius: 6.r),
                    _box(width: 64.w, height: 12.h, radius: 6.r),
                  ],
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _box(
                            width: double.infinity,
                            height: 14.h,
                            radius: 7.r,
                          ),
                          SizedBox(height: 6.h),
                          _box(width: 160.w, height: 14.h, radius: 7.r),
                        ],
                      ),
                    ),
                    SizedBox(width: 12.w),
                    _box(width: 30.w, height: 30.h, radius: 6.r),
                  ],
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
