import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/constants/app_colors.dart';

class AllPaymentOptionShimmer extends StatelessWidget {
  const AllPaymentOptionShimmer({super.key, this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.primary.withValues(alpha: 0.38),
      highlightColor: AppColors.white.withValues(alpha: 0.8),
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          color: AppColors.primary.withValues(alpha: 0.01),
          child: Column(
            children: [
              _headerSection(),
              SizedBox(height: 12.h),
              _paymentList(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 30.h),
                child: _box(height: 52.h, radius: 14.r),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _headerSection() {
    return Stack(
      children: [
        Container(
          height: 340.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.35),
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(18.w, 120.h, 18.w, 18.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _box(width: 220.w, height: 22.h, radius: 8.r),
                SizedBox(height: 8.h),
                _box(width: 180.w, height: 22.h, radius: 8.r),
                SizedBox(height: 10.h),
                _box(width: 240.w, height: 14.h, radius: 7.r),
              ],
            ),
          ),
        ),
        Positioned(
          top: 52.h,
          left: 18.w,
          child: Row(
            children: [_box(width: 38.w, height: 38.h)],
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 36.h,
          child: Center(
            child: Container(
              width: 220.w,
              height: 180.h,
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(24.r),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _paymentList() {
    return ListView.separated(
      itemCount: itemCount,
      shrinkWrap: true,
      padding: EdgeInsets.all(18.r),
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (_, _) => SizedBox(height: 13.h),
      itemBuilder: (_, index) => Container(
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(12.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Row(
          children: [
            _circle(size: 18.w),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _box(width: index.isEven ? 120.w : 150.w, height: 14.h),
                  SizedBox(height: 6.h),
                  _box(width: index.isEven ? 84.w : 100.w, height: 11.h),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _box(width: 58.w, height: 14.h),
                SizedBox(height: 6.h),
                _box(width: 52.w, height: 11.h),
              ],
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
