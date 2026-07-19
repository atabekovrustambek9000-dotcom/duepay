import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/constants/app_colors.dart';

class VirtualCardPageShimmer extends StatelessWidget {
  const VirtualCardPageShimmer({super.key, this.transactionCount = 5});

  final int transactionCount;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.primary40,
      highlightColor: AppColors.primary.withValues(alpha: 0.12),
      child: SafeArea(
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.only(bottom: 100.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 14.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildShimmerBox(height: 24.h, width: 140.w, radius: 24.r),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.all(18.w),
                child: Container(
                  height: 207.h,
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: 18.w,
                    vertical: 22.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary40.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(18.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildShimmerBox(height: 18.h, width: 74.w, radius: 6.r),
                      SizedBox(height: 14.h),
                      _buildShimmerBox(height: 22.h, width: 92.w, radius: 20.r),
                      const Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildShimmerBox(
                                height: 12.h,
                                width: 88.w,
                                radius: 6.r,
                              ),
                              SizedBox(height: 8.h),
                              _buildShimmerBox(
                                height: 16.h,
                                width: 84.w,
                                radius: 6.r,
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              _buildShimmerBox(
                                height: 12.h,
                                width: 102.w,
                                radius: 6.r,
                              ),
                              SizedBox(height: 8.h),
                              _buildShimmerBox(
                                height: 16.h,
                                width: 84.w,
                                radius: 6.r,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 14.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildShimmerBox(height: 20.h, width: 160.w),
                    _buildShimmerBox(height: 18.h, width: 56.w, radius: 18.r),
                  ],
                ),
              ),
              SizedBox(height: 14.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                child: Column(
                  children: List.generate(
                    transactionCount,
                    (index) => Container(
                      margin: EdgeInsets.only(bottom: 14.h),
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 14.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary40.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Row(
                        children: [
                          _buildShimmerBox(
                            height: 36.h,
                            width: 36.h,
                            radius: 8.r,
                          ),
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
                              _buildShimmerBox(
                                height: 20.h,
                                width: 60.w,
                                radius: 20.r,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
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
