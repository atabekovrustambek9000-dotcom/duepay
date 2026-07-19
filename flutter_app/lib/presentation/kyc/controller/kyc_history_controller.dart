import 'package:flutter/foundation.dart';
import 'package:get/state_manager.dart';
import '../../../backend/secure_api_controller.dart';
import '../model/kyc_history_response_model.dart';

class KycHistoryController extends GetxController {
  SecureApiController secureApiController;

  KycHistoryController({required this.secureApiController});

  RxBool isLoading = false.obs;
  RxList<KycItem> kycHistoryList = <KycItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadKycHistory();
  }

  Future<void> loadKycHistory() async {
    await secureApiController.ensureInitialized();
    isLoading.value = true;
    try {
      final response = await secureApiController.api!.kycHistory();
      if (response.status == true) {
        kycHistoryList.value = response.data ?? [];
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(' the error is $e');
      }
    } finally {
      isLoading.value = false;
    }
  }
}

enum KycStatus { pending, rejected, approved }

KycStatus mapStatus(String? status) {
  switch (status?.toLowerCase()) {
    case 'approved':
      return KycStatus.approved;
    case 'rejected':
      return KycStatus.rejected;
    default:
      return KycStatus.pending;
  }
}
