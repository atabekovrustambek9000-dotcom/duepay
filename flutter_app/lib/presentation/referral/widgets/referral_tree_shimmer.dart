import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/constants/app_colors.dart';

class ReferralTreeShimmer extends StatelessWidget {
  const ReferralTreeShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.primary.withValues(alpha: 0.38),
      highlightColor: AppColors.white.withValues(alpha: 0.8),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(18.0.w),
          child: Column(
            children: [
              _buildTreeNode(isRoot: true, level: 0),
              _buildTreeNode(isRoot: false, level: 1),
              _buildTreeNode(isRoot: false, level: 1),
              _buildTreeNode(isRoot: false, level: 2),
              _buildTreeNode(isRoot: false, level: 2),
              _buildTreeNode(isRoot: false, level: 1),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTreeNode({required bool isRoot, required int level}) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          /// TREE CONNECTOR COLUMN
          if (!isRoot)
            SizedBox(
              width: 40.w,
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      width: 2.w,
                      color: AppColors.primary.withValues(alpha: 0.4),
                    ),
                  ),
                  Container(
                    height: 2.h,
                    width: 20.w,
                    color: AppColors.primary.withValues(alpha: 0.4),
                  ),
                  Expanded(
                    child: Container(
                      width: 2.w,
                      color: AppColors.primary.withValues(alpha: 0.4),
                    ),
                  ),
                ],
              ),
            ),

          /// CARD
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: 14.h),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                decoration: BoxDecoration(
                  color: isRoot
                      ? AppColors.primary.withValues(alpha: 0.1)
                      : AppColors.white,
                  borderRadius: BorderRadius.circular(isRoot ? 20.r : 12.r),
                  border: Border.all(
                    color: isRoot
                        ? AppColors.primary
                        : AppColors.primary.withValues(alpha: 0.8),
                    width: isRoot ? 2.w : 1.w,
                  ),
                ),
                child: Row(
                  children: [
                    /// Avatar
                    Container(
                      height: 48.h,
                      width: 48.w,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                    ),

                    SizedBox(width: 14.w),

                    /// Name + subtitle
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _box(height: 16.h, width: 120.w, radius: 6.r),
                          SizedBox(height: 8.h),
                          _box(height: 12.h, width: 160.w, radius: 6.r),
                        ],
                      ),
                    ),

                    /// YOU Badge or Expand Icon
                    if (isRoot)
                      _box(height: 24.h, width: 50.w, radius: 12.r)
                    else
                      _box(height: 22.h, width: 22.w, radius: 4.r),
                  ],
                ),
              ),
            ),
          ),
        ],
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
}
