import 'package:get/get.dart';
import 'package:xanzu/common/controller/country_list_controller/country_list_controller.dart';

import '../../backend/auth_persist_data.dart';
import '../../backend/dio_client.dart';
import '../../backend/links.dart';
import '../../backend/public_api.dart';
import '../../backend/secure_api_controller.dart';
import '../../common/controller/initial_controller/initial_controller.dart';
import '../../common/controller/registration_field_controller/registration_field_controller.dart';
import '../../common/controller/settings_controller/settings_controller.dart';
import '../../common/controller/user_controller/user_controller.dart';
import '../../presentation/language/controller/language_controller.dart';
import '../../presentation/my_cart/controller/cart_controller.dart';
import '../../presentation/no_internet/controller/connectivity_controller.dart';
import '../../presentation/wishlist/controller/wishlist_controller.dart';
import '../../service/hive_wishlist_storage_service.dart';
import '../../service/hive_cart_storage_service.dart';
import '../../service/app_license_service.dart';
import '../../service/biometric_auth_service.dart';

class InitialBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<ConnectivityController>(ConnectivityController());
    Get.put(LicenseService(), permanent: true);
    Get.lazyPut<DioClient>(
      () => DioClient(baseUrl: Links.baseUrl),
      fenix: true,
    );
    Get.lazyPut<PublicApi>(
      () => PublicApi(client: Get.find<DioClient>()),
      fenix: true,
    );
    Get.lazyPut<SecureApiController>(() => SecureApiController(), fenix: true);
    Get.lazyPut<AuthPersistData>(() => AuthPersistData(), fenix: true);
    Get.put<UserController>(
      UserController(secureApiController: Get.find<SecureApiController>()),
      permanent: true,
    );
    Get.lazyPut<BiometricAuthService>(
      () => BiometricAuthService(),
      fenix: true,
    );

    /// Core controllers
    Get.lazyPut(
      () => LanguageController(publicApiController: Get.find()),
      fenix: true,
    );
    Get.lazyPut(() => SettingsController(publicApi: Get.find()), fenix: true);
    Get.lazyPut(
      () => CountryListController(publicApi: Get.find()),
      fenix: true,
    );
    Get.lazyPut(
      () => RegisterFieldsController(publicApi: Get.find()),
      fenix: true,
    );

    /// Local storage services
    Get.lazyPut(() => HiveWishlistStorageService(), fenix: true);
    Get.lazyPut(() => HiveCartStorageService(), fenix: true);

    /// Global controllers
    Get.lazyPut(
      () => WishlistController(storageService: Get.find()),
      fenix: true,
    );
    Get.lazyPut(() => CartController(storageService: Get.find()), fenix: true);

    /// App initializer
    Get.put(InitialController(), permanent: true);
  }
}
