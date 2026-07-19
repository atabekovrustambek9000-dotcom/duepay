import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:xanzu/presentation/home/controller/home_controller.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../../../utils/constants/image_string.dart';

class KycVerificationSection extends StatelessWidget {
  const KycVerificationSection({super.key, required this.controller});

  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 19.w, vertical: 15.h),
          margin: EdgeInsets.symmetric(horizontal: 18.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14.r),
            color: AppColors.white,
            image: DecorationImage(
              image: AssetImage(AppImages.kycBg),
              fit: BoxFit.cover,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,

            children: [
              SvgPicture.asset(AppImages.user, height: 54.h, width: 54.w),
              SizedBox(width: 18.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.kycBannerTitle,
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.arrowColor,
                      ),
                    ),
                    SizedBox(height: 7.h),
                    GestureDetector(
                      onTap: controller.onTapKycBannerAction,
                      child: Text(
                        controller.kycBannerActionText,
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 18.w),
            ],
          ),
        ),
        Positioned(
          right: 30.w,
          top: 10.h,
          child: GestureDetector(
            onTap: controller.hideKycBanner,
            child: Icon(
              Icons.close,
              color: AppColors.textfieldLevelColor,
              size: 22.sp,
            ),
          ),
        ),
      ],
    );
  }
}
