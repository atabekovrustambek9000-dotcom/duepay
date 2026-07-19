import 'package:country_flags/country_flags.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../../../../common/widgets/auth_page/common_auth_page.dart';
import '../../../../../utils/constants/app_colors.dart';
import '../controller/add_mobile_number_controller.dart';
import '../widgets/phone_input_view.dart';

class AddMobileNumberScreen extends GetView<AddMobileNumberController> {
  const AddMobileNumberScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => AuthCommonPage(
        title: "signUp.enterMobileNumber".trns(),
        showArrow: false,
        topWidget: GestureDetector(
          onTap: () => controller.openCountryPicker(context),
          child: CountryFlag.fromCountryCode(
            controller.selectedFlag.value,
            theme: ImageTheme(height: 32.sp, width: 32.sp, shape: Circle()),
          ),
        ),

        formContent: PhoneInputView(),
        onSubmit: controller.onSubmit,
        isLoading: controller.isLoading.value,
        submitText: "signUp.getCode".trns(),
        bottomWidget: Column(
          children: [
            SizedBox(height: Get.size.height * 0.35),
            Text.rich(
              TextSpan(
                text: "signUp.alreadyHaveAccount".trns(),
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
                children: [
                  TextSpan(
                    text: "signUp.signIn".trns(),
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = controller.gotoSignIn,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
