import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

class AllUpcomingInstallmentShimmer extends StatelessWidget {
  const AllUpcomingInstallmentShimmer({super.key, this.itemCount = 13});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.primary40,
      highlightColor: AppColors.primary.withValues(alpha: 0.12),
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.all(18.w),
        itemCount: itemCount,
        separatorBuilder: (_, _) => SizedBox(height: 14.h),
        itemBuilder: (_, _) => _shimmerCard(),
      ),
    );
  }

  Widget _shimmerCard() {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.03),
            blurRadius: 22,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _iconShimmer(),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _box(height: 14.h, width: 170.w),
                SizedBox(height: 8.h),
                _box(height: 14.h, width: 92.w),
              ],
            ),
          ),
          SizedBox(width: 10.w),
          Container(
            width: 95.w,
            height: 35.h,
            decoration: BoxDecoration(
              color: AppColors.primary40.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Center(
              child: _box(height: 12.h, width: 52.w, radius: 6.r),
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconShimmer() {
    return Container(
      width: 40.w,
      height: 40.w,
      decoration: BoxDecoration(
        color: AppColors.bottomNavBackground.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Stack(
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _box(
                  height: 4.h,
                  width: 16.w,
                  radius: 4.r,
                  color: AppColors.white,
                ),
                SizedBox(height: 4.h),
                _box(
                  height: 12.h,
                  width: 14.w,
                  radius: 4.r,
                  color: AppColors.white,
                ),
              ],
            ),
          ),
          Positioned(
            right: 5.w,
            bottom: 5.h,
            child: Container(
              width: 12.w,
              height: 12.w,
              decoration: BoxDecoration(
                color: AppColors.bottomNavBackground.withValues(alpha: 0.18),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: _box(
                  height: 5.h,
                  width: 5.w,
                  radius: 100.r,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _box({
    required double height,
    required double width,
    double radius = 8,
    Color color = AppColors.white,
  }) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
