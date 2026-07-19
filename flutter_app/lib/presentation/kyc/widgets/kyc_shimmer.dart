import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/constants/app_colors.dart';

class KycShimmer extends StatelessWidget {
  const KycShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.primary.withValues(alpha: 0.38),
      highlightColor: AppColors.white.withValues(alpha: 0.8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20.h),
          Padding(
            padding: EdgeInsets.only(left: 18.w),
            child: _box(height: 24.h, width: 200.w, radius: 6.r),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(18.w),
              itemCount: 14,
              itemBuilder: (_, index) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 20.h),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: AppColors.primary.withValues(alpha: 0.33),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 8.h,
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
                            child: _box(
                              height: 18.h,
                              width: 150.w,
                              radius: 6.r,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          _box(height: 16.h, width: 16.w, radius: 4.r),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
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
