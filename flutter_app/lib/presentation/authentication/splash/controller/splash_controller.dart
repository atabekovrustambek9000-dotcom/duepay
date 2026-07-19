import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../app/routes/routes.dart';
import '../../../../backend/auth_persist_data.dart';
import '../../../../backend/secure_api_controller.dart';
import '../../../../common/controller/initial_controller/initial_controller.dart';
import '../../../../common/controller/settings_controller/settings_controller.dart';
import '../../../../common/controller/user_controller/user_controller.dart';

class SplashController extends GetxController {
  final AuthPersistData authPersistData;
  final SettingsController settingsController;
  final SecureApiController secureApiController;

  SplashController({
    required this.authPersistData,
    required this.settingsController,
    required this.secureApiController,
  });

  bool hasSeenOnboarding = false;

  @override
  void onInit() {
    super.onInit();
    _initializeSplash();
  }

  Future<void> _initializeSplash() async {
    await _checkOnboardingStatus();

    await Future.delayed(const Duration(seconds: 3));

    if (!hasSeenOnboarding) {
      Get.offNamed(BaseRoute.onBoarding);
      return;
    }

    final hasToken = await _hasSavedToken();

    if (!hasToken) {
      Get.offNamed(BaseRoute.dashboard);
      return;
    }

    await _handleAuthenticatedStartup();
  }

  Future<bool> _hasSavedToken() async {
    try {
      final authData = await authPersistData.getAuthData();
      return authData.token.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  Future<void> _handleAuthenticatedStartup() async {
    await Get.find<InitialController>().ensureInitialized();

    final userController = _ensureUserController();
    await userController.loadUser(forceRefresh: true);

    final user = userController.user.value;
    final requiresEmailVerification = settingsController.isEmailVerified.value;
    final requiresTwoFaVerification = settingsController.isFaVerified.value;
    final isEmailVerified = user?.isEmailVerified == true;
    final isTwoFaEnabled = user?.twoFa == true;
    final userEmail = user?.email?.trim() ?? '';

    if (requiresEmailVerification && !isEmailVerified && userEmail.isNotEmpty) {
      try {
        await secureApiController.ensureInitialized();
        await secureApiController.api?.emailVerification(email: userEmail);
      } catch (e) {
        if (kDebugMode) {
          debugPrint(e.toString());
        }
      }

      Get.offNamed(
        BaseRoute.emailVerificationOtp,
        arguments: {'email': userEmail},
      );
      return;
    }

    if (requiresTwoFaVerification && isTwoFaEnabled) {
      Get.offNamed(BaseRoute.twoFaVerificationOtp);
      return;
    }

    Get.offNamed(BaseRoute.dashboard);
  }

  UserController _ensureUserController() {
    if (Get.isRegistered<UserController>()) {
      return Get.find<UserController>();
    }
  
    return Get.put<UserController>(
      UserController(secureApiController: secureApiController),
    );
  }

  Future<void> _checkOnboardingStatus() async {
    final prefs = await SharedPreferences.getInstance();
    hasSeenOnboarding = prefs.getBool('has_seen_onboarding') ?? false;
  }
}
