import 'package:flutter/foundation.dart';
import 'package:local_auth/local_auth.dart';

import '../utils/snackbar/snackbar_helper.dart';

class BiometricAuthService {
  final LocalAuthentication biometricService = LocalAuthentication();

  Future<bool> authenticateWithBiometrics() async {
    try {
      final canCheck = await biometricService.canCheckBiometrics;
      final isSupport = await biometricService.isDeviceSupported();
      final available = await biometricService.getAvailableBiometrics();

      if (!isSupport) {
        ToastService.showError(' This device does not support biometrics');
        return false;
      }

      if (!canCheck) {
        ToastService.showError(' Biometrics is not available on this device');
        return false;
      }
      if (canCheck && available.isEmpty) {
        ToastService.showError(
          ' No biometrics enrolled, please add biometrics to continue',
        );
        return false;
      }

      return await biometricService.authenticate(
        localizedReason: 'Please authenticate to continue',
        biometricOnly: true,
      );
    } catch (e) {
      ToastService.showError('Biometric authentication failed');
      if (kDebugMode) {
        debugPrint(' Biometric authentication failed: $e');
      }
      return false;
    }
  }

  Future<bool> isBiometricAvailable() async {
    try {
      final canCheck = await biometricService.canCheckBiometrics;
      final isSupport = await biometricService.isDeviceSupported();
      final available = await biometricService.getAvailableBiometrics();
      return isSupport && canCheck && available.isNotEmpty;
    } catch (e) {
      ToastService.showError('Error checking biometric availability');
      if (kDebugMode) {
        debugPrint(' Biometric authentication failed: $e');
      }
      return false;
    }
  }
}
