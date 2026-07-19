import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../../../app/routes/routes.dart';
import '../../../utils/constants/image_string.dart';

class CommonSuccessPage extends StatelessWidget {
  const CommonSuccessPage({
    super.key,
    this.onPressed,
    this.title,
    this.subTitle,
    this.status,
  });

  final void Function()? onPressed;
  final String? title;
  final String? subTitle;
  final String? status;

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Column(
        children: [
          if (status != "pending")
            Image.asset(AppImages.successBg, height: 200.h),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  status == "pending"
                      ? AppImages.pendingIcon
                      : AppImages.successIcon,
                  height: 62.h,
                ),
                SizedBox(height: 20.h),
                Text(
                  title ?? 'commonSuccess.defaultTitle'.trns(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  subTitle ?? 'commonSuccess.defaultSubtitle'.trns(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.fieldBorderColor,
                  ),
                ),
              ],
            ),
          ),
          Stack(
            children: [
              Transform.flip(
                flipY: true,
                child: Image.asset(AppImages.commonBg, height: 230.h),
              ),
              Positioned(
                left: 18.w,
                right: 18.w,
                bottom: 40.h,
                child: AppButton(
                  text: "commonSuccess.done".trns(),
                  onPressed:
                      onPressed ?? () => Get.offAllNamed(BaseRoute.dashboard),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
