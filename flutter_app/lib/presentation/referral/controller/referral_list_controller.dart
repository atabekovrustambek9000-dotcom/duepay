import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../backend/secure_api_controller.dart';
import '../model/referral_list_response_model.dart';

class ReferralListController extends GetxController {
  SecureApiController secureApiController;

  ReferralListController({required this.secureApiController});

  @override
  void onInit() {
    super.onInit();
    loadReferralList();
  }

  RxBool isListLoading = false.obs;

  RxList<ReferHistory> referHistory = RxList<ReferHistory>();

  Future<void> loadReferralList() async {
    isListLoading.value = true;
    await secureApiController.ensureInitialized();
    try {
      final response = await secureApiController.api!.getReferralList();
      if (response.status == true) {
        referHistory.value = response.data ?? [];
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(' the error is $e');
      }
    } finally {
      isListLoading.value = false;
    }
  }
}
