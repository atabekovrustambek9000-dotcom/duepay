import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/constants/app_colors.dart';

class ProductTypeShimmer extends StatelessWidget {
  final bool showTopList;
  const ProductTypeShimmer({super.key, this.showTopList = true});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.primary.withValues(alpha: 0.38),
      highlightColor: AppColors.white.withValues(alpha: 0.8),
      child: Container(
        color: AppColors.primary.withValues(alpha: 0.01),
        child: Column(
          children: [
            if (showTopList)
              SizedBox(
                height: 40.h,
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: 18.w),
                  scrollDirection: Axis.horizontal,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 5,
                  separatorBuilder: (_, _) => SizedBox(width: 10.w),
                  itemBuilder: (context, index) {
                    final widths = [62.w, 88.w, 106.w, 112.w, 74.w];
                    return Container(
                      width: widths[index],
                      height: 40.h,
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: _box(
                        width: widths[index] * 0.55,
                        height: 12.h,
                        radius: 6.r,
                      ),
                    );
                  },
                ),
              ),
            SizedBox(height: 12.h),
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.all(18.w),
                itemCount: 6,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 18.w,
                  mainAxisSpacing: 18.h,
                  childAspectRatio: 0.7,
                ),
                itemBuilder: (_, _) => _productCardShimmer(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _productCardShimmer() {
    return Container(
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Center(
                  child: _box(width: 92.w, height: 92.h, radius: 16.r),
                ),
              ),
              SizedBox(height: 14.h),
              _box(width: double.infinity, height: 15.h, radius: 8.r),
              SizedBox(height: 4.h),
              Row(
                children: [
                  _box(width: 48.w, height: 13.h, radius: 8.r),
                  SizedBox(width: 4.w),
                  _box(width: 40.w, height: 13.h, radius: 8.r),
                ],
              ),
            ],
          ),
          Positioned(
            top: 0.h,
            left: 0.w,
            child: _box(width: 54.w, height: 20.h, radius: 100.r),
          ),
          Positioned(
            top: 0.h,
            right: 0.w,
            child: _box(width: 25.w, height: 25.h, radius: 100.r),
          ),
        ],
      ),
    );
  }

  Widget _box({double? width, required double height, required double radius}) {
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
