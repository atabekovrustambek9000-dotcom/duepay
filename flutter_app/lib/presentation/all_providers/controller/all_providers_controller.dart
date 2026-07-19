import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:xanzu/backend/public_api.dart';

import '../../home/model/home_response_model.dart';

class AllProvidersController extends GetxController {
  final PublicApi publicApi;
  AllProvidersController({required this.publicApi});

  final isLoading = false.obs;
  final allProviders = <Provider>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadAllProviders();
  }

  Future<void> loadAllProviders() async {
    isLoading.value = true;
    try {
      final response = await publicApi.getAllProviders();
      if (response.status == true) {
        allProviders.assignAll(response.data ?? []);
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      isLoading.value = false;
    }
  }
}
