import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/routes/routes.dart';
import '../../../../backend/auth_data.dart';
import '../../../../backend/auth_persist_data.dart';
import '../../../../backend/public_api.dart';
import '../../../../backend/secure_api_controller.dart';
import '../../../../common/controller/settings_controller/settings_controller.dart';
import '../../../../common/controller/user_controller/user_controller.dart';
import '../../../../common/widgets/extension/translation_extension.dart';
import '../../../../service/biometric_auth_service.dart';
import '../../../../service/notification_api_service.dart';
import '../../../../utils/device/device_utlities.dart';
import '../../../../utils/snackbar/snackbar_helper.dart';
import '../../email_verification/controller/email_verification_controller.dart';
import '../model/login_request_model.dart';

class LoginController extends GetxController {
  ///* -- Dependencies --
  final PublicApi publicApi;
  final AuthPersistData authPersistData;
  final SettingsController settingsController;
  final BiometricAuthService biometricAuthService;

  LoginController({
    required this.publicApi,
    required this.authPersistData,
    required this.settingsController,
    required this.biometricAuthService,
  });

  ///* -- Text Controllers --
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  ///* -- State Management --
  final formKey = GlobalKey<FormState>();
  RxBool isPasswordVisible = false.obs;
  RxBool isLoading = false.obs;
  final RxBool isBiometricEnable = false.obs;
  final RxBool isPressed = false.obs;

  ///* -- Biometric Data --
  final RxString biometricEmail = "".obs;
  final RxString biometricPassword = "".obs;

  ///* -- Lifecycle Methods --
  @override
  void onInit() {
    super.onInit();
    _loadSavedEmail();
    _loadBiometricStatus();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  ///* -- UI Methods --
  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  ///* -- Business Logic --
  Future<void> login({bool isBiometric = false}) async {
    AppDeviceUtils.hideKeyboard();
    if (!isBiometric) {
      if (!formKey.currentState!.validate()) return;
    }
    isLoading.value = true;

    final String email = isBiometric
        ? biometricEmail.value
        : emailController.text.trim();
    final String password = isBiometric
        ? biometricPassword.value
        : passwordController.text;

    try {
      final response = await publicApi.login(
        request: LoginRequestModel(email: email, password: password),
      );
      if (response.status == true) {
        await settingsController.saveLoggedInUserEmail(email);
        await settingsController.saveLoggedInUserPassword(password);
        final token = response.data?.token;
        if (token != null) {
          final authData = AuthData(token: token);
          await authPersistData.setAuthData(authData);
          final secureApiController = Get.find<SecureApiController>();
          await secureApiController.refreshSession();
          await Get.put<NotificationApiService>(
            NotificationApiService(),
          ).postFcmToken();
          final userController = _ensureUserController();
          userController.clearUserState();
          await userController.loadUser(forceRefresh: true);
          await checkEmailVerification();
        } else {
          ToastService.showError("login.loginController.tokenNotFound".trns());
        }
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint("Error: $e");
      }
    } finally {
      isLoading.value = false;
    }
  }

  ///* -- Email Verification --
  Future<void> checkEmailVerification() async {
    final emailVerificationController = Get.put(
      EmailVerificationController(settingsController: Get.find()),
    );
    await emailVerificationController.checkIsEmailVerified(emailController);
  }

  UserController _ensureUserController() {
    if (Get.isRegistered<UserController>()) {
      return Get.find<UserController>();
    }

    return Get.put<UserController>(
      UserController(secureApiController: Get.find<SecureApiController>()),
    );
  }

  ///* -- Biometric Authentication --
  Future<void> loginWithBiometrics() async {
    isPressed.value = true;
    await Future.delayed(const Duration(milliseconds: 200));

    // 1. Check if biometrics are enabled on the device
    if (!isBiometricEnable.value) {
      AppDeviceUtils.vibrate(const Duration(milliseconds: 200));
      ToastService.showError(
        'login.loginController.biometricsNotEnable'.trns(),
      );
      isPressed.value = false;
      return;
    }

    // 2. Check if credentials are saved
    final savedEmail = await SettingsController.getLoggedInUserEmail();
    final savedPassword = await SettingsController.getLoggedInUserPassword();
    if (savedEmail == null || savedPassword == null) {
      AppDeviceUtils.vibrate(const Duration(milliseconds: 200));
      ToastService.showError('login.loginController.noSaveCre'.trns());
      isPressed.value = false;
      return;
    }

    // 3. Authenticate with biometrics
    bool isAuthenticated = await biometricAuthService
        .authenticateWithBiometrics();

    // 4. If successful, proceed with login
    if (isAuthenticated) {
      biometricEmail.value = savedEmail;
      biometricPassword.value = savedPassword;
      await login(isBiometric: true);
    }

    isPressed.value = false;
  }

  ///* -- Private Helper Methods --
  Future<void> _loadBiometricStatus() async {
    final saved = await SettingsController.getBiometricEnableOrDisable();
    isBiometricEnable.value = saved ?? false;
  }

  Future<void> _loadSavedEmail() async {
    final savedEmail = await SettingsController.getLoggedInUserEmail();
    if (savedEmail != null && savedEmail.isNotEmpty) {
      emailController.text = savedEmail;
    }
  }

  ///* -- Navigation --
  void gotoForgotPassword() {
    Get.toNamed(BaseRoute.forgotPassword);
  }

  void gotoSignUp() {
    Get.offNamed(BaseRoute.addMobileNumber);
  }
}
