import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/constants/app_colors.dart';

class ProviderDetailsShimmer extends StatelessWidget {
  const ProviderDetailsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.primary.withValues(alpha: 0.38),
      highlightColor: AppColors.white.withValues(alpha: 0.8),
      direction: ShimmerDirection.ltr,
      child: Column(children: [_buildHeaderShimmer()]),
    );
  }

  Widget _buildHeaderShimmer() {
    return SizedBox(
      height: 383.h,
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        fit: StackFit.expand,
        children: [
          // Background shimmer
          Container(
            height: 383.h,
            width: double.infinity,
            color: AppColors.primary.withValues(alpha: 0.35),
          ),
          // Gradient overlay
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.05),
                  Colors.black.withValues(alpha: 0.10),
                ],
              ),
            ),
          ),
          // Logo placeholder
          Positioned(
            top: 125.h,
            left: 0,
            right: 0,
            child: Center(
              child: _buildShimmerBox(height: 90.h, width: 90.w, radius: 45.r),
            ),
          ),
          // Header bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 100.h,
              padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 40.h),
              child: Row(
                children: [
                  _buildShimmerBox(height: 24.h, width: 24.w, radius: 100.r),
                  const Spacer(),
                  _buildShimmerBox(height: 20.h, width: 60.w),
                  SizedBox(width: 16.w),
                  _buildShimmerBox(height: 24.h, width: 24.w, radius: 100.r),
                ],
              ),
            ),
          ),
          // Provider info
          Positioned(
            top: 230.h,
            left: 30.w,
            right: 30.w,
            child: Column(
              children: [
                _buildShimmerBox(height: 24.h, width: 200.w),
                SizedBox(height: 8.h),
                _buildShimmerBox(height: 16.h, width: double.infinity),
                SizedBox(height: 6.h),
                _buildShimmerBox(height: 16.h, width: 250.w),
                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildShimmerBox(height: 16.h, width: 120.w),
                    SizedBox(width: 4.w),
                    _buildShimmerBox(height: 16.h, width: 16.w, radius: 100.r),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerBox({
    required double height,
    required double width,
    double radius = 8,
  }) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: const Color(0xFFE7ECEE),
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
