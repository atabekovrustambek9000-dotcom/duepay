import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/routes/routes.dart';
import '../../../../backend/secure_api_controller.dart';
import '../../../../common/controller/settings_controller/settings_controller.dart';
import '../../../../common/controller/user_controller/user_controller.dart'; 
import '../../../../common/widgets/extension/translation_extension.dart';
import '../../../../utils/snackbar/snackbar_helper.dart';

class EmailVerificationController extends GetxController {
  final SettingsController settingsController;

  EmailVerificationController({required this.settingsController});

  RxBool isLoading = false.obs;

  Future<void> checkIsEmailVerified(
    TextEditingController emailController, {
    bool isSignUp = false,
  }) async {
    isLoading.value = true;
    try {
      final secureApiController = Get.find<SecureApiController>();
      final userController = Get.isRegistered<UserController>()
          ? Get.find<UserController>()
          : Get.put(
              UserController(secureApiController: secureApiController),
            );
      if (!userController.hasCheckedUser.value) {
        await userController.loadUser();
      }
      final isEmailVerified = settingsController.isEmailVerified.value;
      final emailVerifiedAt = userController.user.value?.isEmailVerified;
      if (kDebugMode) {
        debugPrint(
          'isEmailVerified: $isEmailVerified emailVerifiedAt: $emailVerifiedAt',
        );
      }
      if (isEmailVerified == true && emailVerifiedAt == false) {
        final userEmail = emailController.text.trim();
        if (kDebugMode) {
          debugPrint('userEmail: $userEmail');
        }
        if (userEmail.isNotEmpty) {
          final response = await secureApiController.api!.emailVerification(
            email: userEmail,
          );

          if (response.status == true) {
            Get.toNamed(
              BaseRoute.emailVerificationOtp,
              arguments: {'email': userEmail},
            );
          } else {
            Get.toNamed(
              BaseRoute.emailVerificationOtp,
              arguments: {'email': userEmail},
            );
            ToastService.showError(response.message.toString());
          }
        } else {
          ToastService.showError(
            "login.loginController.userEmailNotFound".trns(),
          );
        }
      } else {
        isSignUp
            ? Get.offAllNamed(BaseRoute.dashboard)
            : userController.user.value?.twoFa == true &&
                  settingsController.isFaVerified.value == true
            ? Get.toNamed(BaseRoute.twoFaVerificationOtp)
            : Get.offAllNamed(BaseRoute.dashboard);
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('the error is $e');
      }
    } finally {
      isLoading.value = false;
    }
  }
}
