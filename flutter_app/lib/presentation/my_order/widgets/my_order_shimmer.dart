import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/constants/app_colors.dart';

class MyOrderShimmer extends StatelessWidget {
  const MyOrderShimmer({super.key, this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.primary40,
      highlightColor: AppColors.primary.withValues(alpha: 0.12),
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        itemCount: itemCount,
        itemBuilder: (context, index) => Container(
          margin: EdgeInsets.only(bottom: 16.h),
          padding: EdgeInsets.all(14.w),
          decoration: BoxDecoration(
            color: AppColors.primary40.withValues(alpha: 0.35),
            border: Border.all(color: AppColors.borderColor),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _box(height: 14.h, width: 120.w)),
                  SizedBox(width: 12.w),
                  _box(height: 28.h, width: 84.w, radius: 20.r),
                ],
              ),
              SizedBox(height: 10.h),
              _box(height: 18.h, width: 110.w),
              SizedBox(height: 14.h),
              const Divider(
                height: 1,
                thickness: 1,
                color: AppColors.borderColor,
              ),
              SizedBox(height: 14.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _box(height: 50.h, width: 50.h, radius: 8.r),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _box(height: 16.h, width: double.infinity),
                        SizedBox(height: 6.h),
                        _box(height: 16.h, width: 90.w),
                      ],
                    ),
                  ),
                  SizedBox(width: 12.w),
                  _box(height: 16.h, width: 48.w),
                ],
              ),
              SizedBox(height: 14.h),
              const Divider(
                height: 1,
                thickness: 1,
                color: AppColors.borderColor,
              ),
              SizedBox(height: 14.h),
              _box(height: 36.h, width: double.infinity, radius: 10.r),
            ],
          ),
        ),
      ),
    );
  }

  Widget _box({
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
