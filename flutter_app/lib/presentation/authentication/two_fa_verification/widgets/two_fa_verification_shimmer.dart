import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../utils/constants/app_colors.dart';

class TwoFaVerificationShimmer extends StatelessWidget {
  const TwoFaVerificationShimmer({
    super.key,
    this.showGenerateLayout = true,
  });

  final bool showGenerateLayout;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.primary.withValues(alpha: 0.38),
      highlightColor: AppColors.white.withValues(alpha: 0.8),
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          color: AppColors.primary.withValues(alpha: 0.01),
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: showGenerateLayout
              ? _generateLayout()
              : _securityLayout(),
        ),
      ),
    );
  }

  Widget _generateLayout() {
    return Column(
      children: [
        SizedBox(height: 170.h),
        _box(width: double.infinity, height: 14.h, radius: 7.r),
        SizedBox(height: 8.h),
        _box(width: 250.w, height: 14.h, radius: 7.r),
        SizedBox(height: 300.h),
        _box(height: 52.h, radius: 14.r),
        SizedBox(height: 24.h),
      ],
    );
  }

  Widget _securityLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(height: 16.h),
        _box(width: double.infinity, height: 14.h, radius: 7.r),
        SizedBox(height: 8.h),
        _box(width: 270.w, height: 14.h, radius: 7.r),
        SizedBox(height: 24.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(14.w),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: _box(width: 190.w, height: 13.h, radius: 7.r),
        ),
        SizedBox(height: 24.h),
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: _box(width: 220.w, height: 220.h, radius: 8.r),
        ),
        SizedBox(height: 24.h),
        _box(width: 96.w, height: 12.h, radius: 6.r),
        SizedBox(height: 10.h),
        _box(height: 72.h, radius: 14.r),
        SizedBox(height: 50.h),
        _box(height: 52.h, radius: 14.r),
        SizedBox(height: 20.h),
      ],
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
