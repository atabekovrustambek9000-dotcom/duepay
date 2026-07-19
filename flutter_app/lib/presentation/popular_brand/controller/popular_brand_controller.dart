import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../backend/public_api.dart';
import '../../home/model/home_response_model.dart';

class PopularBrandController extends GetxController {
  final PublicApi publicApi;
  PopularBrandController({required this.publicApi});

  final isLoading = false.obs;
  final popularBrand = <PopularBrand>[].obs;

  @override
  void onInit() {
    super.onInit();
    getPopularBrands();
  }

  Future<void> getPopularBrands() async {
    isLoading.value = true;
    try {
      final response = await publicApi.getPopularBrandData();
      if (response.status == true) {
        popularBrand.assignAll(response.data ?? []);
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
