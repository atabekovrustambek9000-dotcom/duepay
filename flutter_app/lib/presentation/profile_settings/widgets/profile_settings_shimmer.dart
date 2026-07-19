import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../common/controller/registration_field_controller/registration_field_controller.dart';
import '../../../utils/constants/app_colors.dart';

class ProfileSettingsShimmer extends StatelessWidget {
  const ProfileSettingsShimmer({
    super.key,
    required this.fieldController,
  });

  final RegisterFieldsController fieldController;

  @override
  Widget build(BuildContext context) {
    final sections = <Widget>[
      if (fieldController.showFirstName.value) _fieldBlock(),
      if (fieldController.showLastName.value) _fieldBlock(),
      if (fieldController.showUsername.value) _fieldBlock(),
      if (fieldController.showGender.value) _fieldBlock(),
      _fieldBlock(),
      _fieldBlock(),
      _fieldBlock(),
      _fieldBlock(),
      _fieldBlock(),
      _fieldBlock(height: 52.h, radius: 14.r),
    ];

    return Shimmer.fromColors(
      baseColor: AppColors.primary.withValues(alpha: 0.38),
      highlightColor: AppColors.white.withValues(alpha: 0.8),
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          color: AppColors.primary.withValues(alpha: 0.01),
          padding: EdgeInsets.all(18.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Container(
                      height: 122.h,
                      width: 122.w,
                      padding: EdgeInsets.all(15.w),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Container(
                        decoration: const BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Container(
                      width: 32.w,
                      height: 32.w,
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              ..._withSpacing(sections, 20.h),
              SizedBox(height: 30.h),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _withSpacing(List<Widget> children, double gap) {
    final items = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      items.add(children[i]);
      if (i != children.length - 1) {
        items.add(SizedBox(height: gap));
      }
    }
    return items;
  }

  Widget _fieldBlock({double height = 72, double radius = 14}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _box(width: 100.w, height: 12.h, radius: 6.r),
        SizedBox(height: 10.h),
        _box(height: height, radius: radius),
      ],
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
