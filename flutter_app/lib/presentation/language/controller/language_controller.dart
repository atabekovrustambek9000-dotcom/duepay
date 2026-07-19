import 'package:get/get.dart';

import '../../../backend/public_api.dart';
import '../../../service/translation_service.dart';
import '../model/language_list_response_model.dart';

class LanguageController extends GetxController {
  final PublicApi publicApiController;
  LanguageController({required this.publicApiController});

  RxBool isLoading = false.obs;
  RxBool isSubmitting = false.obs;
  RxList<Language> languageList = <Language>[].obs;
  RxString selectedLang = "".obs;

  Future<void> loadLanguagesAndTranslations() async {
    isLoading.value = true;
    try {
      final response = await publicApiController.getLanguage();
      if (response.status == true) {
        languageList.assignAll(response.data ?? []);

        final defaultLang = languageList.firstWhere(
          (lang) => lang.isDefault == true,
          orElse: () => languageList.first,
        );

        selectedLang.value = defaultLang.locale!;

        final translationResponse = await publicApiController.changeLanguage(
          locale: selectedLang.value,
        );

        if (translationResponse.status == true) {
          final translations = translationResponse.data?.translationsKeys ?? {};

          TranslationService().setTranslations(translations);
        }
      }
    } finally {
      isLoading.value = false;
    }
  }

  // Change language from bottom sheet
  Future<void> changeLanguage(Language language) async {
    selectedLang.value = language.locale!;
    isSubmitting.value = true;

    try {
      final response = await publicApiController.changeLanguage(
        locale: language.locale!,
      );

      if (response.status == true) {
        final translations = response.data?.translationsKeys ?? {};

        TranslationService().setTranslations(translations);

        Get.forceAppUpdate();
        Get.back();
      }
    } finally {
      isSubmitting.value = false;
    }
  }
}
