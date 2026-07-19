import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../common/widgets/common_bg/common_bg.dart';
import '../../../utils/constants/app_colors.dart';

class HomeShimmer extends StatelessWidget {
  const HomeShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.loose,
      alignment: Alignment.topCenter,
      children: [
        const CommonBg(),
        SingleChildScrollView(
          child: Shimmer.fromColors(
            baseColor: AppColors.primary.withValues(alpha: 0.62),
            highlightColor: AppColors.white.withValues(alpha: 0.8),
            period: const Duration(milliseconds: 1400),
            direction: ShimmerDirection.ltr,
            child: Container(
              width: double.infinity,
              color: AppColors.white.withValues(alpha: 0.03),
              child: Column(
                children: [
                  SizedBox(height: 50.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 18.w),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _bar(width: 70.w, height: 10.h),
                              SizedBox(height: 8.h),
                              _bar(width: 120.w, height: 14.h),
                            ],
                          ),
                        ),
                        _circle(size: 40.w),
                        SizedBox(width: 14.w),
                        _circle(size: 40.w),
                      ],
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 18.w),
                    child: Row(
                      children: [
                        Expanded(
                          child: _bar(height: 48.h, radius: 14.r),
                        ),
                        SizedBox(width: 10.w),
                        _bar(height: 48.h, width: 48.w, radius: 14.r),
                      ],
                    ),
                  ),
                  SizedBox(height: 30.h),
                  _sectionHeader(),
                  SizedBox(height: 10.h),
                  _sliderSection(),
                  SizedBox(height: 12.h),
                  _sectionHeader(),
                  SizedBox(height: 16.h),
                  _iconCardList(),
                  SizedBox(height: 25.h),
                  _kycBanner(),
                  SizedBox(height: 17.h),
                  _sectionHeader(),
                  _productGridSection(),
                  SizedBox(height: 12.h),
                  _sectionHeader(),
                  SizedBox(height: 12.h),
                  _brandChipList(),
                  SizedBox(height: 30.h),
                  _sectionHeader(),
                  SizedBox(height: 14.h),
                  _productGridSection(),
                  SizedBox(height: 12.h),
                  _sectionHeader(),
                  SizedBox(height: 16.h),
                  _iconCardList(),
                  SizedBox(height: 30.h),
                  _sectionHeader(),
                  SizedBox(height: 14.h),
                  _productGridSection(),
                  SizedBox(height: 30.h),
                  _sectionHeader(),
                  SizedBox(height: 14.h),
                  _productGridSection(),
                  SizedBox(height: 90.h),
                ],
              ),
            ),
          ),
        ),
      ],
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

  Widget _sliderSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w),
      child: _bar(height: 160.h, radius: 14.r),
    );
  }

  Widget _iconCardList() {
    return SizedBox(
      height: 88.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        itemBuilder: (_, _) => Container(
          width: 88.w,
          padding: EdgeInsets.all(10.r),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.33),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _bar(height: 40.h, width: 40.w, radius: 10.r),
              SizedBox(height: 7.h),
              _bar(height: 12.h, width: 52.w, radius: 6.r),
            ],
          ),
        ),
        separatorBuilder: (_, _) => SizedBox(width: 12.w),
        itemCount: 4,
      ),
    );
  }

  Widget _brandChipList() {
    return SizedBox(
      height: 44.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        itemBuilder: (_, index) => Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.33),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _bar(height: 24.h, width: 24.w, radius: 6.r),
              SizedBox(width: 6.w),
              _bar(
                height: 12.h,
                width: index.isEven ? 60.w : 78.w,
                radius: 6.r,
              ),
            ],
          ),
        ),
        separatorBuilder: (_, _) => SizedBox(width: 12.w),
        itemCount: 4,
      ),
    );
  }

  Widget _kycBanner() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 18.w),
      padding: EdgeInsets.symmetric(horizontal: 19.w, vertical: 15.h),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.33),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          _bar(height: 54.h, width: 54.w, radius: 27.r),
          SizedBox(width: 18.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _bar(height: 12.h, width: double.infinity, radius: 6.r),
                SizedBox(height: 7.h),
                _bar(height: 14.h, width: 120.w, radius: 6.r),
              ],
            ),
          ),
          SizedBox(width: 18.w),
          _bar(height: 18.h, width: 18.w, radius: 9.r),
        ],
      ),
    );
  }

  Widget _productGridSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 0.h),
      child: GridView.builder(
        itemCount: 4,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 18.w,
          mainAxisSpacing: 18.h,
          childAspectRatio: 0.7,
        ),
        itemBuilder: (_, _) => _productCardShimmer(),
      ),
    );
  }

  Widget _productCardShimmer() {
    return Container(
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.33),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Center(
                  child: _bar(height: 92.h, width: 92.w, radius: 16.r),
                ),
              ),
              SizedBox(height: 14.h),
              _bar(height: 15.h, width: double.infinity),
              SizedBox(height: 4.h),
              Row(
                children: [
                  _bar(height: 13.h, width: 48.w),
                  SizedBox(width: 4.w),
                  _bar(height: 13.h, width: 40.w),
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
            child: _circle(size: 25.w),
          ),
        ],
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
      height: height,
      margin: margin != null ? EdgeInsets.symmetric(horizontal: margin) : null,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }

  Widget _circle({required double size}) {
    return Container(
      height: size,
      width: size,
      decoration: const BoxDecoration(
        color: AppColors.white,
        shape: BoxShape.circle,
      ),
    );
  }
}
