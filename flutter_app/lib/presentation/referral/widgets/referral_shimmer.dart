import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/constants/app_colors.dart';

class ReferralShimmer extends StatelessWidget {
  const ReferralShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.primary.withValues(alpha: 0.38),
      highlightColor: AppColors.white.withValues(alpha: 0.8),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(18.0.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(20.w),
                    width: Get.size.width,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.43),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _box(height: 24.h, width: 200.w, radius: 8.r),
                                  SizedBox(height: 10.h),
                                  _box(height: 20.h, width: 150.w, radius: 6.r),
                                ],
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Container(
                              height: 60.h,
                              width: 60.h,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20.h),
                        Container(
                          padding: EdgeInsets.all(12.w),
                          decoration: BoxDecoration(
                            color: AppColors.white.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(14.r),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _box(height: 18.h, width: 80.w, radius: 6.r),
                              _box(height: 18.h, width: 20.w, radius: 6.r),
                            ],
                          ),
                        ),
                        SizedBox(height: 6.h),
                        _box(height: 14.h, width: 180.w, radius: 6.r),
                        SizedBox(height: 20.h),
                        _box(height: 36.h, width: 120.w, radius: 100.r),
                      ],
                    ),
                  ),
                  SizedBox(height: 30.h),
                  ..._buildRulesList(),
                  SizedBox(height: 30.h),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 30.h),
            child: _box(height: 50.h, radius: 8.r),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildRulesList() {
    return List.generate(
      4,
      (index) => Padding(
        padding: EdgeInsets.only(bottom: 16.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 25.w,
              width: 25.w,
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _box(height: 14.h, width: 200.w, radius: 6.r),
                  SizedBox(height: 8.h),
                  _box(height: 14.h, width: 280.w, radius: 6.r),
                ],
              ),
            ),
          ],
        ),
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
