import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:xanzu/utils/snackbar/snackbar_helper.dart';

import '../../../../../app/routes/routes.dart';
import '../../../../../backend/public_api.dart';
import '../../../../../common/widgets/extension/translation_extension.dart';

class VerifyPhoneOtpController extends GetxController {
  final PublicApi publicApi;

  VerifyPhoneOtpController({required this.publicApi});

  var otp = "".obs;
  var secondsRemaining = 30.obs;
  Timer? timer;
  String userPhoneNumber = "";
  String dialCode = "";
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    startTimer();
    if (Get.arguments != null) {
      userPhoneNumber = Get.arguments['phoneNumber'] ?? '';
      dialCode = Get.arguments['dialCode'] ?? '';
    }
  }

  void startTimer() {
    secondsRemaining.value = 45;
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining.value > 0) {
        secondsRemaining.value--;
      } else {
        timer.cancel();
      }
    });
  }

  //* -- API Methods -- *//
  Future<void> resendOtp() async {
    try {
      final response = await publicApi.addMobileNumber(
        phoneNumber: userPhoneNumber,
        dialCode: dialCode,
      );
      if (response.status == true) {
        ToastService.showSuccess("forgotPassword.verifyOtp.otpSuccess");
        startTimer();
      }
    } catch (_) {}
  }

  Future<void> verifyOtp() async {
    if (otp.value.length < 6) {
      ToastService.showError("Enter a valid 6 digit OTP".trns());
      return;
    }
    isLoading.value = true;
    try {
      final response = await publicApi.verifyRegisterOtp(
        phoneNumber: userPhoneNumber,
        dialCode: dialCode,
        otp: otp.value,
      );
      if (response.status == true) {
        ToastService.showSuccess(
          response.message ??
              "forgotPassword.verifyOtp.otpVerifySuccess".trns(),
        );
        Get.toNamed(
          BaseRoute.verifyPersonalInfo,
          arguments: {
            'phoneNumber': userPhoneNumber,
            'otpId': response.data?.otpId,
          },
        );
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint("Error: $e");
      }
    } finally {
      isLoading.value = false;
      otp.value = "";
      userPhoneNumber = "";
      dialCode = "";
    }
  }

  void gotoSignIn() {
    Get.offAllNamed(BaseRoute.login);
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }
}
