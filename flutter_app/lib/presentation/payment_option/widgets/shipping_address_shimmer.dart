import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/constants/app_colors.dart';

class ShippingAddressShimmer extends StatelessWidget {
  const ShippingAddressShimmer({super.key, this.itemCount = 3});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.primary.withValues(alpha: 0.38),
      highlightColor: AppColors.white.withValues(alpha: 0.8),
      child: Container(
        width: double.infinity,
        color: AppColors.primary.withValues(alpha: 0.01),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _box(width: 130.w, height: 16.h, radius: 7.r),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Row(
                    children: [
                      _circle(size: 16.w),
                      SizedBox(width: 4.w),
                      _box(width: 40.w, height: 14.h, radius: 7.r),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            ListView.separated(
              itemCount: itemCount,
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (_, _) => SizedBox(height: 16.h),
              itemBuilder: (_, index) => Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(
                    color: index == 0
                        ? AppColors.primary.withValues(alpha: 0.5)
                        : AppColors.primary.withValues(alpha: 0.18),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: _box(
                                  width: index.isEven ? 70.w : 92.w,
                                  height: 15.h,
                                  radius: 7.r,
                                ),
                              ),
                              SizedBox(width: 8.w),
                              _circle(size: 14.w),
                              SizedBox(width: 4.w),
                              _box(width: 42.w, height: 13.h, radius: 7.r),
                            ],
                          ),
                          SizedBox(height: 8.h),
                          _box(
                            width: double.infinity,
                            height: 13.h,
                            radius: 7.r,
                          ),
                          SizedBox(height: 5.h),
                          _box(width: 180.w, height: 13.h, radius: 7.r),
                          SizedBox(height: 10.h),
                          Row(
                            children: [
                              _circle(size: 15.w),
                              SizedBox(width: 6.w),
                              _box(width: 110.w, height: 14.h, radius: 7.r),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Container(
                      height: 22.h,
                      width: 22.w,
                      padding: EdgeInsets.all(4.r),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.white),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: index == 0 ? AppColors.white : Colors.transparent,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24.h),
            _box(height: 52.h, radius: 14.r),
            SizedBox(height: 30.h),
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

  Widget _circle({required double size}) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: AppColors.white,
        shape: BoxShape.circle,
      ),
    );
  }
}
