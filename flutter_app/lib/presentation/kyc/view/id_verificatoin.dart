import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/controller/settings_controller/settings_controller.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';

import '../../../app/routes/routes.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import '../../../utils/snackbar/snackbar_helper.dart';

class IdVerificationScreen extends StatelessWidget {
  const IdVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SettingsController>();
    return CommonPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CommonHeader(title: '', scrollElevation: 1),
          Spacer(),
          Padding(
            padding: EdgeInsets.all(32.0.r),
            child: Column(
              children: [
                Image.asset(
                  AppImages.verifyId,
                  height: 208.h,
                  fit: BoxFit.cover,
                ),
                SizedBox(height: 60.h),
                Text(
                  'kycVerification.accountVerify'.trns(),
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 13.h),
                Text(
                  'kycVerification.description'.trns(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,

                    color: AppColors.profileTextColor,
                  ),
                ),
                SizedBox(height: 40.h),
                AppButton(
                  text: "kycVerification.continue".trns(),
                  onPressed: () {
                    if (controller.isKycVerified.value == false) {
                      ToastService.showError(
                        'kycVerification.kycNotActive'.trns(),
                      );
                      return;
                    }
                    Get.toNamed(BaseRoute.kyc);
                  },
                ),
              ],
            ),
          ),
          Spacer(),
        ],
      ),
    );
  }
}
