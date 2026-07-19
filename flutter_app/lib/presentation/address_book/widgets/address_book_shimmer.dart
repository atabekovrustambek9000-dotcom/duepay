import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/constants/app_colors.dart';

class AddressBookShimmer extends StatelessWidget {
  const AddressBookShimmer({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.primary.withValues(alpha: 0.38),
      highlightColor: AppColors.white.withValues(alpha: 0.8),
      child: Container(
        color: AppColors.primary.withValues(alpha: 0.01),
        child: ListView.builder(
          padding: EdgeInsets.all(18.w),
          itemCount: itemCount,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (_, index) => Container(
            margin: EdgeInsets.only(bottom: index == itemCount - 1 ? 0 : 16.h),
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          _box(width: 84.w, height: 15.h, radius: 7.r),
                          SizedBox(width: 8.w),
                          _box(width: 54.w, height: 14.h, radius: 7.r),
                        ],
                      ),
                    ),
                    SizedBox(width: 12.w),
                    _box(width: 62.w, height: 30.h, radius: 8.r),
                  ],
                ),
                SizedBox(height: 8.h),
                _box(width: double.infinity, height: 13.h, radius: 7.r),
                SizedBox(height: 5.h),
                _box(width: 210.w, height: 13.h, radius: 7.r),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        _box(width: 15.w, height: 15.h, radius: 100.r),
                        SizedBox(width: 6.w),
                        _box(width: 108.w, height: 14.h, radius: 7.r),
                      ],
                    ),
                    _box(width: 28.w, height: 28.h, radius: 8.r),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _box({double? width, required double height, double radius = 8}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
