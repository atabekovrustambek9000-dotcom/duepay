import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../../../backend/secure_api_controller.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/snackbar/snackbar_helper.dart';
import '../model/referral_success_response.dart';

class ReferralController extends GetxController {
  SecureApiController secureApiController;

  ReferralController({required this.secureApiController});

  @override
  void onInit() {
    super.onInit();
    loadReferral();
  }

  RxBool isLoading = false.obs;
  Rxn<Ref> referral = Rxn<Ref>();
  RxString referralCode = ''.obs;
  RxInt countDown = 0.obs;
  RxString bonus = ''.obs;

  Future<void> loadReferral() async {
    isLoading.value = true;
    await secureApiController.ensureInitialized();
    try {
      final response = await secureApiController.api!.getReferral();
      if (response.status == true) {
        referral.value = response.data;
        referralCode.value = response.data?.referralCode ?? '';
        countDown.value = response.data?.countDown ?? 0;
        bonus.value = response.data?.bonus ?? '';
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(' the error is $e');
      }
    } finally {
      isLoading.value = false;
    }
  }

  void copyToClipboard() {
    Clipboard.setData(ClipboardData(text: referralCode.value));
    ToastService.showSuccess("order_details.copied".trns());
  }

  void shareReferralLink() {
    if (referralCode.value.isNotEmpty) {
      SharePlus.instance.share(
        ShareParams(
          title: "referral.join".trns(),
          uri: Uri.parse(referralCode.value),
        ),
      );
    } else {
      Get.snackbar('Error', 'referral.referralCodeNotAvailable'.trns());
    }
  }
}
