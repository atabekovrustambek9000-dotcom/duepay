import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:xanzu/backend/secure_api_controller.dart';
import 'package:xanzu/common/controller/country_list_controller/country_list_controller.dart';
import 'package:xanzu/common/controller/settings_controller/settings_controller.dart';

import '../../../common/model/country_model.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/snackbar/snackbar_helper.dart';
import '../../all_transaction/model/all_transaction_response_model.dart';
import '../model/card_application_field_model.dart';
import '../model/card_transaction_response_model.dart';
import '../widgets/card_status_page.dart';

class VirtualCardController extends GetxController {
  final SecureApiController secureApiController;
  final SettingsController settingsController;
  final CountryListController countryListController;

  VirtualCardController({
    required this.secureApiController,
    required this.settingsController,
    required this.countryListController,
  });

  final isLoading = false.obs;
  final isInitialLoading = true.obs;
  final isSubmittingApplication = false.obs;
  RxBool backToHome = false.obs;
  final isLoadingMore = false.obs;
  final RxBool hasCard = false.obs;
  final RxString rejectionReason = "".obs;
  final RxString lastCardApplicationStatus = "".obs;
  RxList<Country> countries = <Country>[].obs;
  final Rx<Country> selectedCountry = Country().obs;
  final Rx<CreditBalance> cardDetails = CreditBalance().obs;
  final Rx<Cards> cardInfo = Cards().obs;
  final RxList<Transaction> transactions = <Transaction>[].obs;
  final ScrollController scrollController = ScrollController();
  int currentPage = 1;
  int lastPage = 1;
  bool _hasLoadedInitialData = false;

  ///* -- Text Controllers --
  final formKey = GlobalKey<FormState>();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final countryCodeController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final postalCodeController = TextEditingController();
  final dobController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_scrollListener);
    fetchCardTransactions();
    fetchCountries();
    if (Get.arguments != null &&
        Get.arguments is bool &&
        Get.arguments == true) {
      backToHome.value = true;
    }
  }

  void _scrollListener() {
    if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent - 200 &&
        !isLoadingMore.value) {
      fetchCardTransactions(isLoadMore: true);
    }
  }

  Future<void> fetchCountries() async {
    await countryListController.fetchCountries();
    countries = countryListController.countries;
    selectedCountry.value = countries.firstWhere(
      (country) => country.selected == true,
    );
    countryCodeController.text = selectedCountry.value.dialCode ?? "";
  }

  void selectCountry(Country country) {
    selectedCountry.value = country;
    countryCodeController.text = selectedCountry.value.dialCode ?? "";
  }

  Future<void> fetchCardTransactions({bool isLoadMore = false}) async {
    final shouldShowInitialLoader = !isLoadMore && !_hasLoadedInitialData;

    if (isLoadMore) {
      if (currentPage >= lastPage) return;
      isLoadingMore.value = true;
    } else if (shouldShowInitialLoader) {
      isInitialLoading.value = true;
    } else {
      isLoading.value = true;
      currentPage = 1;
      lastPage = 1;
    }

    try {
      await secureApiController.ensureInitialized();
      final requestPage = isLoadMore ? currentPage + 1 : 1;
      final response = await secureApiController.api!.getCard(
        page: requestPage,
        perPage: 10,
      );

      if (response.status == true) {
        hasCard.value = response.data?.hasCard ?? false;
        rejectionReason.value = response.data?.rejectionReason ?? "";
        cardInfo.value = response.data?.cards ?? Cards();
        lastCardApplicationStatus.value =
            response.data?.lastCardApplicationStatus ?? "";
        cardDetails.value = response.data?.creditBalance ?? CreditBalance();
        final items = response.data?.transactions ?? <Transaction>[];

        if (isLoadMore) {
          transactions.addAll(items);
        } else {
          transactions.assignAll(items);
        }

        currentPage = response.meta?.currentPage ?? requestPage;
        lastPage = response.meta?.lastPage ?? currentPage;
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      if (isLoadMore) {
        isLoadingMore.value = false;
      } else if (shouldShowInitialLoader) {
        _hasLoadedInitialData = true;
        isInitialLoading.value = false;
      } else {
        isLoading.value = false;
      }
    }
  }

  Future<void> applyForCard() async {
    if (!formKey.currentState!.validate()) return;
    if (dobController.text.isEmpty) {
      ToastService.showError("virtualCard.selectBirthday".trns());
      return;
    }
    isSubmittingApplication.value = true;
    try {
      await secureApiController.ensureInitialized();
      final fieldModel = CardApplicationFieldModel(
        firstName: firstNameController.text,
        lastName: lastNameController.text,
        email: emailController.text,
        phoneNumber: countryCodeController.text + phoneNumberController.text,
        address: addressController.text,
        city: cityController.text,
        state: stateController.text,
        postalCode: postalCodeController.text,
        country: selectedCountry.value.name ?? "",
        dob: dobController.text,
      );

      final response = await secureApiController.api!.applyForCard(fieldModel);

      if (response.status == true) {
        formKey.currentState!.reset();
        await fetchCardTransactions();
        Get.to(
          () => CardStatusPage(
            status: lastCardApplicationStatus.value,
            rejectTitle: rejectionReason.value.isNotEmpty
                ? rejectionReason.value
                : null,
          ),
        );
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      isSubmittingApplication.value = false;
    }
  }

  void copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    ToastService.showSuccess("order_details.copied".trns());
  }

  @override
  void onClose() {
    scrollController.removeListener(_scrollListener);
    scrollController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneNumberController.dispose();
    countryCodeController.dispose();
    addressController.dispose();
    cityController.dispose();
    stateController.dispose();
    postalCodeController.dispose();
    dobController.dispose();
    super.onClose();
  }
}
