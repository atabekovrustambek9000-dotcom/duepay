import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../backend/secure_api_controller.dart';
import '../../../../common/controller/user_controller/user_controller.dart';
import '../../../../common/model/user_response_model.dart';
import '../../../../common/widgets/extension/translation_extension.dart';
import '../../../../utils/snackbar/snackbar_helper.dart';

class TwoFaVerificationController extends GetxController {
  SecureApiController secureApiController;
  TwoFaVerificationController({required this.secureApiController});

  RxBool isLoading = false.obs;
  RxBool is2faEnabled = false.obs;
  RxBool is2faDisabled = false.obs;
  Rxn<User> user = Rxn<User>();
  final RxString qrCode = "".obs;
  final TextEditingController otpController = TextEditingController();

  UserController get _userController {
    return Get.isRegistered<UserController>()
        ? Get.find<UserController>()
        : Get.put(UserController(secureApiController: secureApiController));
  }

  bool get shouldShowGenerateScreen {
    final secret = user.value?.google2faSecret?.trim() ?? '';
    return user.value?.twoFa == false && secret.isEmpty && qrCode.value.isEmpty;
  }

  @override
  void onInit() {
    super.onInit();
    initializePage();
  }

  Future<void> initializePage() async {
    isLoading.value = true;
    try {
      await loadUser(forceRefresh: true, showLoader: false);
      if (shouldShowGenerateScreen) {
        return;
      }
      await generateQrCode();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadGenerate2Fa() async {
    isLoading.value = true;
    try {
      await generateQrCode();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadUser({
    bool forceRefresh = false,
    bool showLoader = true,
  }) async {
    if (showLoader) {
      isLoading.value = true;
    }
    await secureApiController.ensureInitialized();
    try {
      await _userController.loadUser(forceRefresh: forceRefresh);
      user.value = _userController.user.value;
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      if (showLoader) {
        isLoading.value = false;
      }
    }
  }

  Future<void> generateQrCode() async {
    try {
      await secureApiController.ensureInitialized();
      final response = await secureApiController.api!.generate2fa(
        status: 'generate',
      );
      if (response.status == true) {
        qrCode.value = response.data?.qrCode ?? "";
        _syncGeneratedSecret(response.data?.secret);
      }
    } finally {}
  }

  Future<void> submitEnable2Fa() async {
    is2faEnabled.value = true;
    if (otpController.text.isEmpty) {
      ToastService.showError("twoFaVerificationPage.validOtpError".trns());
      is2faEnabled.value = false;
      return;
    }
    try {
      await secureApiController.ensureInitialized();
      final response = await secureApiController.api!.generate2fa(
        status: 'enable',
        password: otpController.text,
      );
      if (response.status == true) {
        _syncTwoFaStatus(isEnabled: true);
        ToastService.showSuccess(response.message.toString());
        otpController.clear();
        Get.back();
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      is2faEnabled.value = false;
    }
  }

  Future<void> submitDisable2Fa() async {
    is2faDisabled.value = true;
    if (otpController.text.isEmpty) {
      ToastService.showError("twoFaVerification.validOtpError".trns());
      is2faDisabled.value = false;
      return;
    }
    try {
      await secureApiController.ensureInitialized();
      final response = await secureApiController.api!.generate2fa(
        status: 'disable',
        password: otpController.text,
      );
      if (response.status == true) {
        _syncTwoFaStatus(isEnabled: false);
        ToastService.showSuccess(response.message.toString());
        otpController.clear();
        Get.back();
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      is2faDisabled.value = false;
    }
  }

  void _syncGeneratedSecret(String? secret) {
    final value = secret?.trim() ?? '';
    if (value.isEmpty) return;

    user.value?.google2faSecret = value;
    user.refresh();

    _userController.user.value?.google2faSecret = value;
    _userController.user.refresh();
  }

  void _syncTwoFaStatus({required bool isEnabled}) {
    user.value?.twoFa = isEnabled;
    user.refresh();

    _userController.user.value?.twoFa = isEnabled;
    _userController.user.refresh();
  }
}
