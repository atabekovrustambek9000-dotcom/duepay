import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';

import '../../../common/widgets/auth_text_field/auth_text_field.dart';
import '../../../common/widgets/common_button/app_button.dart';
import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/validators/form_validation.dart';
import '../controller/settings_password_change_controller.dart';

class SettingsPasswordChangeScreen
    extends GetView<SettingsPasswordChangeController> {
  const SettingsPasswordChangeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Form(
        key: controller.formKey,
        child: Column(
          children: [
            CommonHeader(
              title: "setting.changePassword".trns(),
              scrollElevation: 1,
            ),
            SizedBox(height: 12.h),
            Obx(
              () => Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(18.0.w),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      AuthTextField(
                        label: "setting.currentPasswordLabel".trns(),
                        hintText: "setting.currentPasswordHint".trns(),
                        controller: controller.currentPasswordController,
                        icon: Icons.lock_outline,
                        isPassword: true,
                        validator: (value) =>
                            FormValidation.validatePassword(value),
                        isVisible: controller.isCurrentPasswordVisible.value,
                        onVisibilityToggle:
                            controller.toggleCurrentPasswordVisibility,
                      ),
                      SizedBox(height: 16.h),
                      AuthTextField(
                        label: "setting.newPasswordLabel".trns(),
                        hintText: "setting.newPasswordHint".trns(),

                        controller: controller.passwordController,
                        icon: Icons.lock_outline,
                        isPassword: true,
                        validator: (value) =>
                            FormValidation.validatePassword(value),
                        isVisible: controller.isPasswordVisible.value,
                        onVisibilityToggle: controller.togglePasswordVisibility,
                      ),
                      SizedBox(height: 16.h),
                      AuthTextField(
                        label: "setting.confirmPasswordLabel".trns(),

                        hintText: "setting.confirmPasswordHint".trns(),
                        controller: controller.confirmPasswordController,
                        icon: Icons.lock_outline,
                        isPassword: true,
                        validator: (value) =>
                            FormValidation.validateRegisterConfirmPassword(
                              controller.passwordController.text,
                              value,
                            ),
                        isVisible: controller.isConfirmPasswordVisible.value,
                        onVisibilityToggle:
                            controller.toggleConfirmPasswordVisibility,
                      ),
                      SizedBox(height: 40.h),
                      AppButton(
                        text: 'setting.saveChangesButton'.trns(),
                        onPressed: controller.postSettingsPasswordChange,
                        isLoading: controller.isLoading.value,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
