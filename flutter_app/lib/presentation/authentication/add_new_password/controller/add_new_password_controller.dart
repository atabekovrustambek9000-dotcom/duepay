import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:xanzu/backend/public_api.dart';

import '../../../../app/routes/routes.dart';
import '../../../../common/widgets/extension/translation_extension.dart';
import '../../../../utils/device/device_utlities.dart';
import '../../../../utils/snackbar/snackbar_helper.dart';
import '../model/change_password_response_model.dart';

class AddNewPasswordController extends GetxController {
  final PublicApi publicApi;
  AddNewPasswordController({required this.publicApi});

  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  // Password visibility
  RxBool isPasswordVisible = false.obs;
  RxBool isConfirmPasswordVisible = false.obs;
  RxBool isLoading = false.obs;
  String userEmail = '';
  String otp = '';

  @override
  void onInit() {
    if (Get.arguments != null) {
      userEmail = Get.arguments['email'] ?? '';
      otp = Get.arguments['otp'] ?? '';
    }
    super.onInit();
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  Future<void> changePassword() async {
    AppDeviceUtils.hideKeyboard();
    if (!formKey.currentState!.validate()) return;
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2));
    isLoading.value = false;
    try {
      final response = await publicApi.changePassword(
        request: ChangePasswordResponseModel(
          email: userEmail,
          otp: otp,
          password: passwordController.text,
          passwordConfirmation: confirmPasswordController.text,
        ),
      );
      if (response.status == true) {
        Get.offAllNamed(BaseRoute.login);
        ToastService.showSuccess(
          "forgotPassword.changePassword.passwordChangeSuccess".trns(),
        );
      }
    } catch (_) {
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
