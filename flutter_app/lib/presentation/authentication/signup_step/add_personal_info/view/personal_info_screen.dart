import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../app/routes/routes.dart';
import '../../../../../common/widgets/auth_page/common_auth_page.dart';
import '../../../../../common/widgets/auth_text_field/auth_text_field.dart';
import '../../../../../common/widgets/extension/translation_extension.dart';
import '../../../../../common/widgets/selector_field/selector_field.dart';
import '../../../../../utils/constants/app_colors.dart';
import '../../../../../utils/validators/form_validation.dart';
import '../controller/personal_info_controller.dart';
import '../widgets/terms_condition.dart';

class PersonalInfoScreen extends GetView<PersonalInfoController> {
  const PersonalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fieldController = controller.registerFieldsController;
    return Obx(
      () => PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) async {
          if (didPop) {
            return;
          }
          Get.offAllNamed(BaseRoute.login);
        },
        child: AuthCommonPage(
          title: "signUp.personalInfo".trns(),
          showArrow: false,
          onRefresh: controller.loadRegisterFields,
          formContent: Form(
            key: controller.formKey,
            child: Column(
              children: [
                if (fieldController.showFirstName.value) ...[
                  AuthTextField(
                    hintText: "signUp.firstNameHint".trns(),
                    label: "signUp.firstName".trns(),
                    isRequired: fieldController.validateFirstName.value,
                    keyboardType: TextInputType.emailAddress,
                    controller: controller.firstNameController,
                    validator: (fieldController.validateFirstName.value)
                        ? (value) => FormValidation.validateFirstName(value)
                        : null,
                  ),
                  SizedBox(height: 20.h),
                ],
                if (fieldController.showLastName.value) ...[
                  AuthTextField(
                    hintText: "signUp.lastNameHint".trns(),
                    label: "signUp.lastName".trns(),
                    isRequired: fieldController.validateLastName.value,
                    keyboardType: TextInputType.emailAddress,
                    controller: controller.lastNameController,
                    validator: (fieldController.validateLastName.value)
                        ? (value) => FormValidation.validateLastName(value)
                        : null,
                  ),
                  SizedBox(height: 20.h),
                ],
                if (fieldController.showUsername.value) ...[
                  AuthTextField(
                    hintText: "signUp.userNameHint".trns(),
                    label: "signUp.userName".trns(),
                    isRequired: fieldController.validateUsername.value,
                    keyboardType: TextInputType.emailAddress,
                    controller: controller.usernameController,
                    validator: (fieldController.validateUsername.value)
                        ? (value) => FormValidation.validateUsername(value)
                        : null,
                  ),
                  SizedBox(height: 20.h),
                ],
                AuthTextField(
                  hintText: "signUp.emailHint".trns(),
                  label: "signUp.email".trns(),
                  keyboardType: TextInputType.emailAddress,
                  controller: controller.emailController,
                  validator: (value) => FormValidation.validateEmail(value),
                  autofillHints: const [AutofillHints.email],
                ),
                SizedBox(height: 20.h),
                if (fieldController.showGender.value) ...[
                  CommonSelectorField(
                    label: 'signUp.gender'.trns(),
                    hintText: 'signUp.genderHint'.trns(),
                    bottomSheetTitle: 'signUp.genderList'.trns(),
                    isRequired: fieldController.validateGender.value,
                    items: controller.genderList,
                    isLoading: false.obs,
                    height: 0.32.sh,
                    selectedItem: controller.selectedGender,
                    onItemSelected: controller.selectGender,
                    itemLabelBuilder: (item) => item,
                    itemIdBuilder: (item) => item,
                  ),
                  SizedBox(height: 20.h),
                ],
                if (fieldController.showReferralCode.value) ...[
                  AuthTextField(
                    hintText: "signUp.referralCodeHint".trns(),
                    label: "signUp.referralCode".trns(),
                    isRequired: fieldController.validateReferralCode.value,
                    keyboardType: TextInputType.emailAddress,
                    controller: controller.referralController,
                    validator: (fieldController.validateReferralCode.value)
                        ? (value) => FormValidation.validateCustomField(
                            value ?? '',
                            'signUp.referralCode'.trns(),
                          )
                        : null,
                  ),
                  SizedBox(height: 20.h),
                ],
                AuthTextField(
                  hintText: "signUp.passwordHint".trns(),
                  label: "signUp.password".trns(),
                  controller: controller.passwordController,
                  isPassword: true,
                  validator: (value) => FormValidation.validatePassword(value),
                  isVisible: controller.isPasswordVisible.value,
                  onVisibilityToggle: controller.togglePasswordVisibility,
                ),
                SizedBox(height: 20.h),
                AuthTextField(
                  hintText: "signUp.confirmPasswordHint".trns(),
                  label: "signUp.confirmPassword".trns(),
                  controller: controller.confirmPasswordController,
                  isPassword: true,
                  validator: (value) =>
                      FormValidation.validateRegisterConfirmPassword(
                        controller.confirmPasswordController.text,
                        value,
                      ),
                  isVisible: controller.isConfirmPasswordVisible.value,
                  onVisibilityToggle:
                      controller.toggleConfirmPasswordVisibility,
                ),
                SizedBox(height: 20.h),

                TeamsCondition(controller: controller),
              ],
            ),
          ),
          onSubmit: controller.signup,
          isLoading: controller.isLoading.value,
          submitText: "signUp.createAccount".trns(),
          bottomWidget: Column(
            children: [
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
      ),
    );
  }
}
