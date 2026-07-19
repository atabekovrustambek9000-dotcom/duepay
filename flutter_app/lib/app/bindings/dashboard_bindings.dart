import 'package:get/get.dart';

import '../../backend/public_api.dart';
import '../../backend/secure_api_controller.dart';
import '../../common/controller/country_list_controller/country_list_controller.dart';
import '../../common/controller/search_filter_controller/search_filter_controller.dart';
import '../../common/controller/settings_controller/settings_controller.dart';
import '../../common/controller/user_controller/user_controller.dart';
import '../../presentation/custom_bottom_navbar/controller/bottom_navbar_controller.dart';
import '../../presentation/home/controller/home_controller.dart';
import '../../presentation/my_wallet/controller/wallet_controller.dart';
import '../../presentation/settings/controller/app_settings_controller.dart';
import '../../presentation/virtual_card/controller/virtual_card_controller.dart';

class DashboardBindings extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<UserController>()) {
      Get.lazyPut<UserController>(
        () => UserController(
          secureApiController: Get.find<SecureApiController>(),
        ),
        fenix: true,
      );
    }
    Get.lazyPut<BottomNavController>(() => BottomNavController());
    Get.lazyPut<SearchFilterController>(
      () => SearchFilterController(publicApi: Get.find<PublicApi>()),
      fenix: true,
    );
    Get.lazyPut<HomeController>(
      () => HomeController(
        publicApi: Get.find<PublicApi>(),
        userController: Get.find<UserController>(),
        settingsController: Get.find<SettingsController>(),
      ),
      fenix: true,
    );
    Get.lazyPut<WalletController>(
      () => WalletController(
        secureApiController: Get.find<SecureApiController>(),
        homeController: Get.find<HomeController>(),
      ),
      fenix: true,
    );
    Get.lazyPut<VirtualCardController>(
      () => VirtualCardController(
        secureApiController: Get.find<SecureApiController>(),
        settingsController: Get.find<SettingsController>(),
        countryListController: Get.find<CountryListController>(),
      ),
      fenix: true,
    );
    Get.lazyPut<AppSettingsController>(
      () => AppSettingsController(
        settingsController: Get.find<SettingsController>(),
      ),
      fenix: true,
    );
  }
}
