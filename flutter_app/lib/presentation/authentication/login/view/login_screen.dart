import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/auth_page/common_auth_page.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../../../app/routes/routes.dart';
import '../../../../common/widgets/auth_text_field/auth_text_field.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/validators/form_validation.dart';
import '../controller/login_controller.dart';

class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

  void _goBackToDashboard(BuildContext context) {
    if (Navigator.of(context).canPop()) {
      Get.back();
      return;
    }

    Get.offAllNamed(BaseRoute.dashboard);
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          _goBackToDashboard(context);
        },
        child: AuthCommonPage(
          title: "login.title".trns(),
          showArrow: true,
          onBack: () => _goBackToDashboard(context),
          formContent: Form(
            key: controller.formKey,
            child: Column(
              children: [
                AuthTextField(
                  hintText: "login.emailHint".trns(),
                  label: "login.emailLabel".trns(),
                  keyboardType: TextInputType.emailAddress,
                  controller: controller.emailController,
                  validator: (value) => FormValidation.validateEmail(value),
                  autofillHints: const [AutofillHints.email],
                ),
                SizedBox(height: 20.h),
                AuthTextField(
                  hintText: "login.passwordHint".trns(),
                  label: "login.passwordLabel".trns(),
                  controller: controller.passwordController,
                  isPassword: true,
                  validator: (value) => FormValidation.validatePassword(value),
                  isVisible: controller.isPasswordVisible.value,
                  onVisibilityToggle: controller.togglePasswordVisibility,
                  autofillHints: const [AutofillHints.password],
                ),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: .end,
                  children: [
                    GestureDetector(
                      onTap: controller.gotoForgotPassword,
                      child: Text(
                        "login.forgotPasswordQuestion".trns(),
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          onSubmit: controller.login,
          isLoading: controller.isLoading.value,
          submitText: "login.signIn".trns(),
          bottomWidget: Column(
            children: [
              Text.rich(
                TextSpan(
                  text: "login.noAccount".trns(),
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                  children: [
                    TextSpan(
                      text: "login.signUp".trns(),
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = controller.gotoSignUp,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
