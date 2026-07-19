import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/constants/app_colors.dart';

class TransactionShimmer extends StatelessWidget {
  final int itemCount;
  final EdgeInsets? padding;

  const TransactionShimmer({super.key, this.itemCount = 5, this.padding});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.primary40,
      highlightColor: AppColors.primary.withValues(alpha: 0.12),
      child: SingleChildScrollView(
        padding:
            padding ?? EdgeInsets.only(left: 18.w, right: 18.w, bottom: 100.h),
        child: Column(
          children: List.generate(
            itemCount,
            (index) => Container(
              margin: EdgeInsets.only(bottom: 14.h),
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
              decoration: BoxDecoration(
                color: AppColors.primary40.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  _buildShimmerBox(height: 36.h, width: 36.h, radius: 100.r),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildShimmerBox(height: 16.h, width: 150.w),
                        SizedBox(height: 6.h),
                        _buildShimmerBox(height: 12.h, width: 100.w),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _buildShimmerBox(height: 16.h, width: 70.w),
                      SizedBox(height: 8.h),
                      _buildShimmerBox(height: 20.h, width: 60.w, radius: 20.r),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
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
        color: AppColors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
