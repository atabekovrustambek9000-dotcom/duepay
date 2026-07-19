import 'package:get/get.dart';

import '../../../backend/public_api.dart';

class RegisterFieldsController extends GetxController {
  final PublicApi publicApi;
  RegisterFieldsController({required this.publicApi});
  final RxBool isLoading = false.obs;

  final RxBool showFirstName = false.obs;
  final RxBool validateFirstName = false.obs;
  final RxBool showLastName = false.obs;
  final RxBool validateLastName = false.obs;
  final RxBool showUsername = false.obs;
  final RxBool validateUsername = false.obs;
  final RxBool showReferralCode = false.obs;
  final RxBool validateReferralCode = false.obs;
  final RxBool showGender = false.obs;
  final RxBool validateGender = false.obs;

  Future<void> loadRegisterFields() async {
    isLoading.value = true;
    await fetchRegisterFields();
    isLoading.value = false;
  }

  Future<void> fetchRegisterFields() async {
    try {
      final response = await publicApi.getRegistrationField();
      if (response.status == true && response.data != null) {
        showUsername.value =
            response.data
                ?.firstWhereOrNull((field) => field.key == "username_show")
                ?.value ==
            "1";
        validateUsername.value =
            response.data
                ?.firstWhereOrNull(
                  (field) => field.key == "username_validation",
                )
                ?.value ==
            "1";
        showFirstName.value =
            response.data
                ?.firstWhereOrNull((field) => field.key == "first_name_show")
                ?.value ==
            "1";
        validateFirstName.value =
            response.data
                ?.firstWhereOrNull(
                  (field) => field.key == "first_name_validation",
                )
                ?.value ==
            "1";
        showLastName.value =
            response.data
                ?.firstWhereOrNull((field) => field.key == "last_name_show")
                ?.value ==
            "1";
        validateLastName.value =
            response.data
                ?.firstWhereOrNull(
                  (field) => field.key == "last_name_validation",
                )
                ?.value ==
            "1";
        showReferralCode.value =
            response.data
                ?.firstWhereOrNull((field) => field.key == "referral_code_show")
                ?.value ==
            "1";
        validateReferralCode.value =
            response.data
                ?.firstWhereOrNull(
                  (field) => field.key == "referral_code_validation",
                )
                ?.value ==
            "1";
        showGender.value =
            response.data
                ?.firstWhereOrNull((field) => field.key == "gender_show")
                ?.value ==
            "1";
        validateGender.value =
            response.data
                ?.firstWhereOrNull((field) => field.key == "gender_validation")
                ?.value ==
            "1";
      }
    } catch (e) {
      Get.log("Error fetching registration fields: $e");
    } finally {}
  }
}
