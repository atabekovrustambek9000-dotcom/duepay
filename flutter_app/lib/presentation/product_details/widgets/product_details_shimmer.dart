import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import '../../../utils/constants/app_colors.dart';

class ProductDetailsShimmer extends StatelessWidget {
  const ProductDetailsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Shimmer.fromColors(
        baseColor: AppColors.primary40,
        highlightColor: AppColors.primary.withValues(alpha: 0.12),
        child: Column(
          children: [
            // Image Slider Section
            SizedBox(height: 10.h),
            _bar(height: 205.h, radius: 20.r, margin: 18.w),
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _bar(width: 28.w, height: 8.h, radius: 10.r),
                SizedBox(width: 8.w),
                _bar(width: 8.w, height: 8.h, radius: 10.r),
                SizedBox(width: 8.w),
                _bar(width: 8.w, height: 8.h, radius: 10.r),
              ],
            ),
            Container(
              margin: EdgeInsets.only(top: 10.h),
              padding: EdgeInsets.only(top: 30.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Product Info Section
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 18.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _bar(height: 24.h, radius: 4.r),
                            ),
                            SizedBox(width: 50.w),
                          ],
                        ),
                        SizedBox(height: 8.h),
                        _bar(width: 150.w, height: 24.h, radius: 4.r),
                        SizedBox(height: 15.h),
                        Row(
                          children: [
                            _bar(width: 80.w, height: 20.h, radius: 4.r),
                            SizedBox(width: 10.w),
                            _bar(width: 60.w, height: 16.h, radius: 4.r),
                            const Spacer(),
                            _bar(width: 50.w, height: 18.h, radius: 4.r),
                          ],
                        ),
                        SizedBox(height: 12.h),
                        _bar(width: 140.w, height: 16.h, radius: 4.r),
                      ],
                    ),
                  ),

                  // Attribute Section
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 18.w,
                      vertical: 20.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _bar(width: 100.w, height: 18.h, radius: 4.r),
                        SizedBox(height: 14.h),
                        Row(
                          children: [
                            _bar(width: 80.w, height: 42.h, radius: 8.r),
                            SizedBox(width: 12.w),
                            _bar(width: 80.w, height: 42.h, radius: 8.r),
                            SizedBox(width: 12.w),
                            _bar(width: 80.w, height: 42.h, radius: 8.r),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Quantity Selector Section
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 18.w,
                      vertical: 10.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _bar(width: 140.w, height: 18.h, radius: 4.r),
                        SizedBox(height: 14.h),
                        _bar(width: 150.w, height: 48.h, radius: 30.r),
                        SizedBox(height: 10.h),
                        _bar(width: 110.w, height: 14.h, radius: 4.r),
                      ],
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 18.w,
                      vertical: 16.h,
                    ),
                    child: _bar(height: 1.5.h, radius: 0),
                  ),

                  // Tabs
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 18.w),
                    child: Row(
                      children: [
                        _bar(width: 110.w, height: 35.h, radius: 4.r),
                        SizedBox(width: 20.w),
                        _bar(width: 110.w, height: 35.h, radius: 4.r),
                      ],
                    ),
                  ),

                  SizedBox(height: 24.h),

                  // Detailed Tab Content (Multiple lines of "text" blocks)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 18.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _bar(height: 14.h, radius: 4.r),
                        SizedBox(height: 10.h),
                        _bar(height: 14.h, radius: 4.r),
                        SizedBox(height: 10.h),
                        _bar(width: 300.w, height: 14.h, radius: 4.r),
                        SizedBox(height: 10.h),
                        _bar(width: 250.w, height: 14.h, radius: 4.r),
                        SizedBox(height: 10.h),
                        _bar(width: 280.w, height: 14.h, radius: 4.r),
                      ],
                    ),
                  ),

                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bar({
    double? width,
    required double height,
    double radius = 10,
    double? margin,
  }) {
    return Container(
      width: width ?? double.infinity,
      margin: margin != null ? EdgeInsets.symmetric(horizontal: margin) : null,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
