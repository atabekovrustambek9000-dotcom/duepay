import 'package:get/get.dart';

import '../../../presentation/language/controller/language_controller.dart';
import '../settings_controller/settings_controller.dart';

class InitialController extends GetxController {
  final RxBool isInitialized = false.obs;
  Future<void>? _initializationFuture;

  @override
  void onInit() {
    super.onInit();
    ensureInitialized();
  }

  Future<void> ensureInitialized() async {
    if (isInitialized.value) {
      return;
    }

    if (_initializationFuture != null) {
      await _initializationFuture;
      return;
    }

    _initializationFuture = initializeApp();
    await _initializationFuture;
    _initializationFuture = null;
  }

  Future<void> initializeApp() async {
    try {
      await Future.wait([
        Get.find<LanguageController>().loadLanguagesAndTranslations(),
        Get.find<SettingsController>().fetchSettings(),
      ]);
    } catch (e) {
      Get.log('Initialization error: $e');
    } finally {
      isInitialized.value = true;
    }
  }

  Future<void> reinitializeApp() async {
    isInitialized.value = false;
    _initializationFuture = null;
    await ensureInitialized();
  }
}
