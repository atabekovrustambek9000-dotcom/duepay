import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';

class NoInternetScreen extends StatelessWidget {
  const NoInternetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(AppImages.noInternet, height: 90.h, width: 90.w),
              SizedBox(height: 20.h),
              Text(
                'noInternet.title'.trns(),
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                'noInternet.message'.trns(),
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16.sp, color: AppColors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
