import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:xanzu/backend/auth_data.dart';
import 'package:xanzu/backend/auth_persist_data.dart';
import 'package:xanzu/backend/secure_api_controller.dart';
import 'package:xanzu/common/controller/user_controller/user_controller.dart';

import '../../../../../app/routes/routes.dart';
import '../../../../../backend/public_api.dart';
import '../../../../../common/controller/registration_field_controller/registration_field_controller.dart';
import '../../../../../common/controller/settings_controller/settings_controller.dart';
import '../../../../../common/widgets/extension/translation_extension.dart';
import '../../../../../service/notification_api_service.dart';
import '../../../../../utils/device/device_utlities.dart';
import '../../../../../utils/snackbar/snackbar_helper.dart';
import '../../../email_verification/controller/email_verification_controller.dart';
import '../model/register_request_model.dart';

class PersonalInfoController extends GetxController {
  final PublicApi publicApi;
  final SettingsController settingsController;
  final RegisterFieldsController registerFieldsController;
  final AuthPersistData authPersistData;

  PersonalInfoController({
    required this.publicApi,
    required this.settingsController,
    required this.registerFieldsController,
    required this.authPersistData,
  });

  ///* -- Text Controllers --
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final usernameController = TextEditingController();
  final countryController = TextEditingController();
  final referralController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final genderController = TextEditingController();

  ///* -- State Management --
  final formKey = GlobalKey<FormState>();
  RxBool agreeToTerms = false.obs;
  RxBool isPasswordVisible = false.obs;
  RxBool isConfirmPasswordVisible = false.obs;
  RxBool isLoading = false.obs;
  final RxBool isBiometricEnable = false.obs;
  RxList<String> genderList = ["Male", "Female", "Other"].obs;
  RxString selectedGender = "Male".obs;
  RxInt otpId = 0.obs;
  RxString userPhoneNumber = "".obs;

  @override
  void onInit() {
    super.onInit();
    loadRegisterFields();
    if (Get.arguments != null) {
      userPhoneNumber.value = Get.arguments['phoneNumber'] ?? '';
      otpId.value = Get.arguments['otpId'] ?? '';
    }
  }

  //* -- UI Methods --
  Future<void> loadRegisterFields() async {
    await registerFieldsController.loadRegisterFields();
  }

  void selectGender(String gender) {
    selectedGender.value = gender;
    genderController.text = gender;
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  void toggleAgreeToTerms(bool? value) {
    agreeToTerms.value = value ?? false;
  }

  //* -- API Methods -- *//
  Future<void> signup() async {
    AppDeviceUtils.hideKeyboard();
    if (!formKey.currentState!.validate()) return;
    if (!agreeToTerms.value) {
      ToastService.showError("signUp.signUpController.agreementError".trns());
      return;
    }
    isLoading.value = true;
    try {
      final response = await publicApi.register(
        request: RegisterRequestModel(
          firstName: firstNameController.text.trim(),
          lastName: lastNameController.text.trim(),
          username: usernameController.text.trim(),
          email: emailController.text.trim(),
          otpId: otpId.value.toString(),
          gender: genderController.text.trim() == "Male"
              ? "male"
              : genderController.text.trim() == "Female"
              ? "female"
              : "other",
          password: passwordController.text.trim(),
          passwordConfirmation: confirmPasswordController.text.trim(),
          invite: referralController.text.trim(),
          phone: userPhoneNumber.value,
          iAgree: agreeToTerms.value,
        ),
      );
      if (response.status == true) {
        await settingsController.saveBiometricEnableOrDisable(false);
        await SettingsController.deleteLoggedInUserEmail();
        await SettingsController.deleteLoggedInUserPassword();

        final token = response.data?.token;
        if (token != null) {
          final authData = AuthData(token: token);
          await authPersistData.setAuthData(authData);
          await Get.put<NotificationApiService>(
            NotificationApiService(),
          ).postFcmToken();
          final userController = _ensureUserController();
          userController.clearUserState();
          await userController.loadUser(forceRefresh: true);
          await checkEmailVerification();
        }
      } else {
        ToastService.showError(response.message.toString());
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint("Error: $e");
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> checkEmailVerification() async {
    final emailVerificationController = Get.put(
      EmailVerificationController(settingsController: Get.find()),
    );
    await emailVerificationController.checkIsEmailVerified(
      emailController,
      isSignUp: true,
    );
  }

  UserController _ensureUserController() {
    if (Get.isRegistered<UserController>()) {
      return Get.find<UserController>();
    }

    return Get.put<UserController>(
      UserController(secureApiController: Get.find<SecureApiController>()),
    );
  }

  ///* -- Navigation --

  void gotoSignIn() {
    Get.offAllNamed(BaseRoute.login);
  }

  @override
  void onClose() {
    super.onClose();
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    usernameController.dispose();
    countryController.dispose();
    referralController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    genderController.dispose();
  }
}
