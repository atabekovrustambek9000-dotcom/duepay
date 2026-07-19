import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';

import '../../../common/controller/settings_controller/settings_controller.dart';
import '../../../service/biometric_auth_service.dart';
import '../../../utils/snackbar/snackbar_helper.dart';

class AppSettingsController extends GetxController {
  final RxBool isBiometricEnable = false.obs;
  final RxBool isTwoFaEnable = false.obs;
  final SettingsController settingsController;

  AppSettingsController({required this.settingsController});

  @override
  void onInit() {
    super.onInit();
    loadBiometricStatus();
  }

  Future<void> loadBiometricStatus() async {
    final savedBiometric =
        await SettingsController.getBiometricEnableOrDisable();
    isBiometricEnable.value = savedBiometric ?? false;

    isTwoFaEnable.value = Get.find<SettingsController>().isFaVerified.value;
  }

  Future<void> toggleBiometric() async {
    final LocalAuthentication auth = LocalAuthentication();
    final biometricServiceAuth = BiometricAuthService();
    final isSupported = await auth.isDeviceSupported();
    final isAvailable = await biometricServiceAuth.isBiometricAvailable();

    if (!isSupported) {
      ToastService.showError('This device does not support biometrics.');
      return;
    }

    if (!isAvailable) {
      ToastService.showError('Biometrics is not available on this device.');
      return;
    }
    final isAuthenticated = await biometricServiceAuth
        .authenticateWithBiometrics();
    if (isAuthenticated) {
      isBiometricEnable.value = !isBiometricEnable.value;
      await Get.find<SettingsController>().saveBiometricEnableOrDisable(
        isBiometricEnable.value,
      );
      ToastService.showSuccess(
        isBiometricEnable.value
            ? 'Biometric authentication enabled.'
            : 'Biometric authentication disabled.',
      );
    }
  }
}
