import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/routes/routes.dart';
import '../../../../backend/auth_persist_data.dart';
import '../../../../backend/secure_api_controller.dart';

import '../../../../common/controller/settings_controller/settings_controller.dart';
import '../../../../common/widgets/extension/translation_extension.dart';
import '../../../../utils/snackbar/snackbar_helper.dart';

class DeleteAccountController extends GetxController {
  final controller = Get.find<SecureApiController>();
  final settingsController = Get.find<SettingsController>();

  final TextEditingController reasonController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  RxBool isLoading = false.obs;

  Future<void> deleteAccount() async {
    if (!formKey.currentState!.validate()) return;
    isLoading.value = true;
    await controller.ensureInitialized();
    try {
      final response = await controller.api!.deleteUserAccount(
        reason: reasonController.text.trim(),
      );
      if (response.status == true) {
        await AuthPersistData().deleteAuthData();
        await settingsController.saveBiometricEnableOrDisable(false);
        await SettingsController.deleteLoggedInUserEmail();
        await SettingsController.deleteLoggedInUserPassword();
        ToastService.showSuccess(
          response.message ?? "deleteAccount.deleteSuccess".trns(),
        );
        Get.offAllNamed(BaseRoute.dashboard);
      } else {
        ToastService.showError(
          response.message ?? "deleteAccount.deleteFailed".trns(),
        );
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    reasonController.dispose();
    super.onClose();
  }
}
