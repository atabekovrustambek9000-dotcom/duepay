import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/model/country_model.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/utils/snackbar/snackbar_helper.dart';

import '../../../../../app/routes/routes.dart';
import '../../../../../backend/public_api.dart';
import '../../../../../common/controller/country_list_controller/country_list_controller.dart';
import '../../../../../utils/device/device_utlities.dart';
import '../widgets/bottom_sheet_country_selector.dart';

class AddMobileNumberController extends GetxController {
  final CountryListController countryListController;
  final PublicApi publicApi;

  AddMobileNumberController({
    required this.countryListController,
    required this.publicApi,
  });

  ///* -- Text Controllers --
  final phoneController = TextEditingController();
  final countryCodeController = TextEditingController();
  RxBool isLoading = false.obs;

  RxList<Country> countryList = <Country>[].obs;
  final RxList<Country> filteredCountries = <Country>[].obs;
  final RxString selectedCountry = ''.obs;
  final RxString selectedFlag = ''.obs;
  final searchController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    showCountryList();
  }

  Future<void> showCountryList() async {
    await countryListController.fetchCountries();

    countryList.assignAll(countryListController.countries);
    filteredCountries.assignAll(countryList);

    if (countryList.isNotEmpty) {
      final selectCountry = countryList.firstWhereOrNull(
        (country) => country.selected == true,
      );

      countryCodeController.text = selectCountry?.dialCode ?? '+88';
      selectedFlag.value = selectCountry?.code ?? '';
      selectedCountry.value = selectCountry?.name ?? '';
    }
  }

  void searchCountry(String query) {
    if (query.trim().isEmpty) {
      filteredCountries.assignAll(countryList);
    } else {
      filteredCountries.assignAll(
        countryList.where(
          (country) =>
              country.name!.toLowerCase().contains(query.toLowerCase()),
        ),
      );
    }
  }

  void resetCountrySearch() {
    searchController.clear();
    filteredCountries.assignAll(countryList);
  }

  void selectCountry({
    required String country,
    required String code,
    required String flag,
  }) {
    selectedCountry.value = country;
    selectedFlag.value = flag;
    countryCodeController.text = code;
  }

  Future<void> onSubmit() async {
    AppDeviceUtils.hideKeyboard();
    if (phoneController.text.isEmpty || phoneController.text.length < 10) {
      ToastService.showError('signUp.validPhoneNumber'.trns());
      return;
    }
    isLoading.value = true;
    try {
      final response = await publicApi.addMobileNumber(
        phoneNumber: phoneController.text,
        dialCode: countryCodeController.text,
      );
      if (response.status == true) {
        ToastService.showSuccess(response.message.toString());
        Get.toNamed(
          BaseRoute.verifyMobileNumber,
          arguments: {
            'dialCode': countryCodeController.text,
            'phoneNumber': phoneController.text,
          },
        );
        phoneController.clear();
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint("Error: $e");
      }
    } finally {
      isLoading.value = false;
    }
  }

  void openCountryPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const CountryPickerBottomSheet(),
    );
  }

  void gotoSignIn() {
    Get.offNamed(BaseRoute.login);
  }

  @override
  void onClose() {
    phoneController.dispose();
    super.onClose();
  }
}
