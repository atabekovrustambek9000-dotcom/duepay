import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../backend/secure_api_controller.dart';
import '../model/referral_tree_resonse_model.dart';

class ReferralTreeController extends GetxController {
  SecureApiController secureApiController;

  ReferralTreeController({required this.secureApiController});

  @override
  void onInit() {
    super.onInit();
    loadReferralTree();
  }

  RxBool isTreeLoading = false.obs;

  RxSet<int> expanded = <int>{}.obs;
  RxList<Tree> tree = RxList<Tree>();

  Future<void> loadReferralTree() async {
    isTreeLoading.value = true;
    await secureApiController.ensureInitialized();
    try {
      final response = await secureApiController.api!.getReferralTree();
      if (response.status == true) {
        tree.add(response.data ?? Tree());
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(' the error is $e');
      }
    } finally {
      isTreeLoading.value = false;
    }
  }

  void toggle(int index) {
    if (expanded.contains(index)) {
      expanded.remove(index);
    } else {
      expanded.add(index);
    }
  }
}
