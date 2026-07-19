import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

class MyWalletPageShimmer extends StatelessWidget {
  const MyWalletPageShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.primary40,
      highlightColor: AppColors.primary.withValues(alpha: 0.12),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.only(bottom: 100.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200.h,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.bottomNavBackground,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(100.r),
                  bottomRight: Radius.circular(100.r),
                ),
              ),
            ),
            SizedBox(height: 20.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Row(
                children: [
                  Expanded(
                    child: _actionButtonShimmer(
                      backgroundColor: AppColors.primary40.withValues(
                        alpha: 0.35,
                      ),
                    ),
                  ),
                  SizedBox(width: 24.w),
                  Expanded(
                    child: _actionButtonShimmer(
                      backgroundColor: AppColors.primary40.withValues(
                        alpha: 0.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 22.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Column(
                children: List.generate(
                  3,
                  (_) => Padding(
                    padding: EdgeInsets.only(bottom: 18.h),
                    child: _upcomingInstallmentCard(),
                  ),
                ),
              ),
            ),
            SizedBox(height: 6.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _box(height: 18.h, width: 92.w),
                  _box(height: 14.h, width: 48.w, radius: 16.r),
                ],
              ),
            ),
            SizedBox(height: 12.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Column(
                children: List.generate(
                  4,
                  (_) => Container(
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
                        _box(height: 36.h, width: 36.h, radius: 100.r),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _box(height: 16.h, width: 150.w),
                              SizedBox(height: 6.h),
                              _box(height: 12.h, width: 100.w),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            _box(height: 16.h, width: 70.w),
                            SizedBox(height: 8.h),
                            _box(height: 20.h, width: 60.w, radius: 20.r),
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
    );
  }

  Widget _upcomingInstallmentCard() {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.primary40.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _installmentIconShimmer(),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _box(height: 15.h, width: 132.w, radius: 6.r),
                    SizedBox(height: 7.h),
                    Row(
                      children: [
                        _box(height: 13.h, width: 74.w, radius: 6.r),
                        SizedBox(width: 6.w),
                        _box(height: 13.h, width: 7.w, radius: 6.r),
                        SizedBox(width: 6.w),
                        _box(height: 13.h, width: 64.w, radius: 6.r),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              _payNowButtonShimmer(),
            ],
          ),
          SizedBox(height: 6.h),
          Row(
            children: [
              SizedBox(width: 50.w),
              Expanded(
                child: _box(height: 13.h, width: 110.w, radius: 6.r),
              ),
              SizedBox(width: 12.w),
              _scheduleLinkShimmer(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _installmentIconShimmer() {
    return Container(
      width: 40.w,
      height: 40.w,
      decoration: BoxDecoration(
        color: AppColors.bottomNavBackground.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Stack(
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _box(
                  height: 4.h,
                  width: 16.w,
                  radius: 4.r,
                  color: AppColors.white,
                ),
                SizedBox(height: 4.h),
                _box(
                  height: 12.h,
                  width: 14.w,
                  radius: 4.r,
                  color: AppColors.white,
                ),
              ],
            ),
          ),
          Positioned(
            right: 5.w,
            bottom: 5.h,
            child: Container(
              width: 12.w,
              height: 12.w,
              decoration: BoxDecoration(
                color: AppColors.bottomNavBackground.withValues(alpha: 0.18),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: _box(
                  height: 5.h,
                  width: 5.w,
                  radius: 100.r,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _payNowButtonShimmer() {
    return Container(
      width: 90.w,
      height: 28.h,
      decoration: BoxDecoration(
        color: AppColors.primary40.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Center(
        child: _box(height: 11.h, width: 46.w, radius: 6.r),
      ),
    );
  }

  Widget _scheduleLinkShimmer() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _box(height: 13.h, width: 82.w, radius: 6.r),
        SizedBox(width: 4.w),
        _box(height: 10.h, width: 10.w, radius: 10.r),
      ],
    );
  }

  Widget _actionButtonShimmer({required Color backgroundColor}) {
    return Container(
      height: 48.h,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _box(height: 16.h, width: 16.w, radius: 16.r),
            SizedBox(width: 8.w),
            Flexible(
              child: _box(height: 14.h, width: 72.w, radius: 6.r),
            ),
          ],
        ),
      ),
    );
  }

  Widget _box({
    required double height,
    required double width,
    double radius = 8,
    Color color = AppColors.white,
  }) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
