import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../app/routes/routes.dart';
import '../../../backend/public_api.dart';
import '../../home/model/home_response_model.dart';

class ProviderDetailsController extends GetxController {
  final PublicApi publicApi;
  ProviderDetailsController({required this.publicApi});

  final isLoading = false.obs;
  final provider = Rxn<Provider>();
  final listings = <FlashSaleProduct>[].obs;
  final RxInt providerId = 0.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map && args.containsKey('providerId')) {
      providerId.value = args['providerId'] as int;
    }
    fetchProviderDetails();
  }

  Future<void> fetchProviderDetails() async {
    isLoading.value = true;
    try {
      final response = await publicApi.getAllProviderDetails(providerId.value);
      if (response.status == true) {
        provider.value = response.data?.provider ?? Provider();
        listings.assignAll(response.data?.listings ?? []);
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      isLoading.value = false;
    }
  }

  void gotoProducts() => Get.toNamed(BaseRoute.productScreen);
}
