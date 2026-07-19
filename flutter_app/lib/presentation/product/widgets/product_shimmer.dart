import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/constants/app_colors.dart';

class ProductShimmer extends StatelessWidget {
  const ProductShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.primary40,
      highlightColor: AppColors.primary.withValues(alpha: 0.12),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Row(
                children: [
                  Expanded(
                    child: _bar(height: 48.h, radius: 14.r),
                  ),
                  SizedBox(width: 12.w),
                  _bar(height: 48.h, width: 48.w, radius: 14.r),
                ],
              ),
            ),
            SizedBox(height: 20.h),
            _sectionHeader(),
            SizedBox(height: 12.h),
            _horizontalList(height: 213.h, count: 2),
            SizedBox(height: 20.h),
            _sectionHeader(),
            SizedBox(height: 12.h),
            _horizontalList(height: 213.h, count: 2),
            SizedBox(height: 20.h),
            _sectionHeader(),
            SizedBox(height: 12.h),
            _horizontalList(height: 213.h, count: 2),
            SizedBox(height: 30.h),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _bar(width: 110.w, height: 14.h),
          _bar(width: 50.w, height: 10.h),
        ],
      ),
    );
  }

  Widget _horizontalList({required double height, required int count}) {
    return SizedBox(
      height: height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        itemBuilder: (_, _) => _productCardShimmer(
          width: Get.size.width / 2 - 27.w,
          height: height,
        ),
        separatorBuilder: (_, _) => SizedBox(width: 17.w),
        itemCount: count,
      ),
    );
  }

  Widget _productCardShimmer({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: AppColors.primary40.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Center(
                  child: _bar(height: 92.h, width: width * 0.62, radius: 16.r),
                ),
              ),
              SizedBox(height: 14.h),
              _bar(height: 15.h, width: width * 0.72),
              SizedBox(height: 6.h),
              Row(
                children: [
                  _bar(height: 13.h, width: 48.w),
                  SizedBox(width: 6.w),
                  _bar(height: 13.h, width: 38.w),
                ],
              ),
            ],
          ),
          Positioned(
            top: 0.h,
            left: 0.w,
            child: _bar(height: 20.h, width: 54.w, radius: 100.r),
          ),
          Positioned(
            top: 0.h,
            right: 0.w,
            child: _bar(height: 23.h, width: 23.h, radius: 100.r),
          ),
        ],
      ),
    );
  }

  Widget _bar({double? width, required double height, double radius = 10}) {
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
