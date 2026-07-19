import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../../../common/widgets/auth_page/common_auth_page.dart';
import '../../../../utils/constants/app_colors.dart';
import '../controller/email_verification_otp_controller.dart';

class EmailVerificationOtp extends GetView<EmailVerificationOtpController> {
  const EmailVerificationOtp({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => AuthCommonPage(
        title: "emailVerification.title".trns(),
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
            Text.rich(
              TextSpan(
                text: "emailVerification.notReceiveCode".trns(),
                style: TextStyle(
                  letterSpacing: 0,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary60,
                ),
                children: [
                  TextSpan(
                    text: "emailVerification.resendCode".trns(),
                    recognizer: TapGestureRecognizer()
                      ..onTap = controller.secondsRemaining.value == 0
                          ? controller.resendOtp
                          : null,
                    style: TextStyle(
                      letterSpacing: 0,
                      color: controller.secondsRemaining.value == 0
                          ? AppColors.primary
                          : AppColors.textPrimary,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        onSubmit: controller.verifyOtp,
        isLoading: controller.isLoading.value,
        submitText: "emailVerification.verifyEmail".trns(),
      ),
    );
  }
}
