import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../backend/public_api.dart';
import '../../home/model/home_response_model.dart';

class TrendingCategoryController extends GetxController {
  final PublicApi publicApi;
  TrendingCategoryController({required this.publicApi});

  final isLoading = false.obs;
  final trendingCategories = <PopularBrand>[].obs;

  @override
  void onInit() {
    super.onInit();
    getTrendingCategories();
  }

  Future<void> getTrendingCategories() async {
    isLoading.value = true;
    try {
      final response = await publicApi.getCategoryData();
      if (response.status == true) {
        trendingCategories.assignAll(response.data ?? []);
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
