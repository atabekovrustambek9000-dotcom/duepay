import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../../common/widgets/auth_page/common_auth_page.dart';
import '../../../../common/widgets/extension/translation_extension.dart';
import '../../../../utils/constants/app_colors.dart';
import '../controller/two_fa_verification_controller.dart';

class TwoFaVerifyOtp extends GetView<TwoFaVerificationOtpController> {
  const TwoFaVerifyOtp({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => AuthCommonPage(
        title: "twoFaVerificationPage.title".trns(),
        showArrow: true,
        formContent: Column(
          children: [
            PinCodeTextField(
              appContext: context,
              length: 6,
              onChanged: (value) => controller.otp.value = value,
              enableActiveFill: true,
              animationType: AnimationType.fade,
              keyboardType: TextInputType.number,
              hintCharacter: "-",
              hintStyle: TextStyle(
                color: AppColors.textfieldHintColor,
                fontWeight: FontWeight.w400,
              ),
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.all(Radius.circular(14.r)),

                fieldHeight: 48.h,
                fieldWidth: 48.w,
                activeFillColor: AppColors.white,
                inactiveFillColor: AppColors.textfieldColor,
                selectedFillColor: AppColors.white,
                inactiveColor: AppColors.transparent,
                selectedColor: AppColors.fieldBorderColor,
                activeColor: AppColors.fieldBorderColor,
                activeBorderWidth: 1.w,
                selectedBorderWidth: 1.w,
              ),
            ),
            SizedBox(height: 20.h),
          ],
        ),
        onSubmit: controller.verifyOtp,
        isLoading: controller.isLoading.value,
        submitText: "twoFaVerification.verifyButton".trns(),
      ),
    );
  }
}
