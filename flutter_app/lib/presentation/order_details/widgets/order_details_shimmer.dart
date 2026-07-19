import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/constants/app_colors.dart';

class OrderDetailsShimmer extends StatelessWidget {
  const OrderDetailsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(18.w),
      child: Shimmer.fromColors(
        baseColor: AppColors.primary.withValues(alpha: 0.5),
        highlightColor: AppColors.white.withValues(alpha: 0.6),
        direction: ShimmerDirection.ltr,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOrderHeaderCard(),
            SizedBox(height: 30.h),
            _buildOrderSummaryCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderHeaderCard() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            children: [
              _buildShimmerBox(height: 50.h, width: 50.w, radius: 14.r),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _buildShimmerBox(height: 16.h, width: 140.w),
                        SizedBox(width: 7.w),
                        _buildShimmerBox(
                          height: 19.h,
                          width: 19.w,
                          radius: 100.r,
                        ),
                      ],
                    ),
                    SizedBox(height: 5.h),
                    _buildShimmerBox(height: 14.h, width: 120.w),
                  ],
                ),
              ),
              SizedBox(width: 12.w),
              _buildShimmerBox(height: 25.h, width: 25.w, radius: 100.r),
            ],
          ),
          SizedBox(height: 20.h),
          // Tracking Steps
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildShimmerBox(height: 20.h, width: 20.w, radius: 100.r),
              SizedBox(width: 6.w),
              Expanded(
                child: _buildShimmerBox(height: 3.h, width: double.infinity),
              ),
              SizedBox(width: 10.w),
              _buildShimmerBox(height: 22.h, width: 22.w, radius: 100.r),
              SizedBox(width: 10.w),
              Expanded(
                child: _buildShimmerBox(height: 3.h, width: double.infinity),
              ),
              SizedBox(width: 6.w),
              _buildShimmerBox(height: 22.h, width: 22.w, radius: 100.r),
            ],
          ),
          SizedBox(height: 14.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildShimmerBox(height: 14.h, width: double.infinity),
              ),
              SizedBox(width: 22.w),
              Expanded(
                child: _buildShimmerBox(height: 14.h, width: double.infinity),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          _buildDivider(),
          SizedBox(height: 20.h),
          // Courier Info
          Row(
            children: [
              _buildShimmerBox(height: 40.h, width: 40.w, radius: 100.r),
              SizedBox(width: 14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildShimmerBox(height: 14.h, width: 100.w),
                    SizedBox(height: 4.h),
                    _buildShimmerBox(height: 12.h, width: 150.w),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildShimmerBox(height: 12.h, width: 80.w),
                      SizedBox(width: 8.w),
                      _buildShimmerBox(
                        height: 18.h,
                        width: 18.w,
                        radius: 100.r,
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  _buildShimmerBox(height: 12.h, width: 100.w),
                ],
              ),
            ],
          ),
          SizedBox(height: 20.h),
          _buildDivider(),
          SizedBox(height: 20.h),
          // Products Title
          _buildShimmerBox(height: 14.h, width: 160.w),
          SizedBox(height: 16.h),
          // Product Items
          ...List.generate(
            2,
            (index) => Padding(
              padding: EdgeInsets.only(bottom: 16.h),
              child: Row(
                children: [
                  _buildShimmerBox(height: 40.h, width: 40.w, radius: 7.r),
                  SizedBox(width: 14.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildShimmerBox(height: 14.h, width: 180.w),
                        SizedBox(height: 4.h),
                        _buildShimmerBox(height: 13.h, width: 140.w),
                      ],
                    ),
                  ),
                  _buildShimmerBox(height: 14.h, width: 80.w),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSummaryCard() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildShimmerBox(height: 14.h, width: 160.w),
          SizedBox(height: 12.h),
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Column(
              children: List.generate(
                5,
                (index) => Padding(
                  padding: EdgeInsets.symmetric(vertical: 9.h),
                  child: Row(
                    children: [
                      _buildShimmerBox(height: 12.h, width: 80.w),
                      const Spacer(),
                      if (index == 0) ...[
                        _buildShimmerBox(
                          height: 20.h,
                          width: 60.w,
                          radius: 20.r,
                        ),
                      ] else ...[
                        _buildShimmerBox(height: 13.h, width: 60.w),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(height: 1.h, color: AppColors.borderColor);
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
