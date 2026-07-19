import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/routes/routes.dart';
import '../../../../backend/public_api.dart';
import '../../../../common/widgets/extension/translation_extension.dart';
import '../../../../utils/device/device_utlities.dart';
import '../../../../utils/snackbar/snackbar_helper.dart';

class ForgotPasswordController extends GetxController {
  final PublicApi publicApi;

  ForgotPasswordController({required this.publicApi});

  ///* -- Text Controllers --
  final emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  RxBool isLoading = false.obs;

  Future<void> onSubmit() async {
    AppDeviceUtils.hideKeyboard();
    if (!formKey.currentState!.validate()) return;
    isLoading.value = true;

    try {
      final response = await publicApi.forgotPassword(
        email: emailController.text.trim(),
      );
      if (response.status == true) {
        ToastService.showSuccess(
          response.message ?? "forgotPassword.otpSendSuccess".trns(),
        );
        Get.toNamed(
          BaseRoute.verifyOtp,
          arguments: {'email': emailController.text.trim()},
        );
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint("Error: $e");
      }
    } finally {
      emailController.clear();
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
