import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../../../common/widgets/auth_page/common_auth_page.dart';
import '../../../../common/widgets/auth_text_field/auth_text_field.dart';
import '../../../../utils/validators/form_validation.dart';
import '../controller/forgot_password_controller.dart';

class ForgotPasswordScreen extends GetView<ForgotPasswordController> {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Form(
        key: controller.formKey,
        child: AuthCommonPage(
          title: "forgotPassword.title".trns(),
          showArrow: true,
          formContent: Column(
            children: [
              AuthTextField(
                hintText: "forgotPassword.emailHint".trns(),
                label: "signUp.email".trns(),
                keyboardType: TextInputType.emailAddress,
                controller: controller.emailController,
                validator: (value) => FormValidation.validateEmail(value),
              ),
            ],
          ),
          onSubmit: controller.onSubmit,
          isLoading: controller.isLoading.value,
          submitText: "forgotPassword.sendResetCode".trns(),
        ),
      ),
    );
  }
}
