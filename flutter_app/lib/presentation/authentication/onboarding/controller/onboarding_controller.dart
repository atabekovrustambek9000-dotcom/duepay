import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:xanzu/presentation/authentication/onboarding/model/onboarding_response_model.dart';

import '../../../../app/routes/routes.dart';
import '../../../../backend/public_api.dart';

class OnboardingController extends GetxController {
  final PublicApi publicApi;
  OnboardingController({required this.publicApi});

  final PageController pageController = PageController();
  final RxInt currentIndex = 0.obs;
  final RxBool isLoading = false.obs;
  RxList<OnboardingImages> onboardingPages = <OnboardingImages>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchOnboardingData();
  }

  Future<void> fetchOnboardingData() async {
    try {
      isLoading.value = true;
      final response = await publicApi.getOnboardingData();
      if (response.status == true) {
        onboardingPages.value = response.data ?? [];
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      isLoading.value = false;
    }
  }

  void onPageChanged(int index) {
    currentIndex.value = index;
  }

  void nextPage() {
    if (currentIndex.value < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _saveOnboardingSeen();
      Get.offAllNamed(BaseRoute.dashboard);
    }
  }

  void skip() {
    _saveOnboardingSeen();
    Get.offAllNamed(BaseRoute.dashboard);
  }

  Future<void> _saveOnboardingSeen() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool("has_seen_onboarding", true);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
