import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../../../app/routes/routes.dart';
import '../../../../common/widgets/common_button/app_button.dart';
import '../../../../common/widgets/common_page/common_page.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/image_string.dart';

class LoginOrSignUpRequiredScreen extends StatelessWidget {
  const LoginOrSignUpRequiredScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      color: AppColors.white,
      child: Column(
        children: [
          CommonHeader(title: ''),
          SizedBox(height: 50.h),
          Image.asset(AppImages.companyLogo, height: 28.h, fit: BoxFit.contain),
          SizedBox(height: 20.h),
          Text(
            'authRequired.message'.trns(),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.arrowColor,
            ),
          ),
          SizedBox(height: 60.h),
          SvgPicture.asset(AppImages.loginSignUpBg, width: Get.width),
          SizedBox(height: 70.h),
          Padding(
            padding: EdgeInsets.all(30.w),
            child: AppButton(
              text: 'authRequired.button'.trns(),
              height: 48.h,
              borderRadius: 14.r,
              backgroundColor: AppColors.primary,
              textStyle: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              onPressed: () {
                Get.toNamed(BaseRoute.login);
              },
            ),
          ),
        ],
      ),
    );
  }
}
