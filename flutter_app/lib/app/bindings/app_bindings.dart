import 'package:get/get.dart';
import 'package:xanzu/presentation/add_money/controller/add_money_controller.dart';
import 'package:xanzu/presentation/all_notification/controller/all_notification_controller.dart';
import 'package:xanzu/presentation/all_transaction/controller/all_transaction_controller.dart';
import 'package:xanzu/presentation/authentication/forgot_password/controller/forgot_password_controller.dart';
import 'package:xanzu/presentation/authentication/login/controller/login_controller.dart';
import 'package:xanzu/presentation/authentication/signup_step/add_personal_info/controller/personal_info_controller.dart';
import 'package:xanzu/presentation/authentication/two_fa_verification/controller/two_fa_verification_controller.dart';
import 'package:xanzu/presentation/bnpl_installment_payment/controller/bnpl_payment_controller.dart';
import 'package:xanzu/presentation/kyc/controller/kyc_controller.dart';
import 'package:xanzu/presentation/my_cart/controller/cart_controller.dart';
import 'package:xanzu/presentation/my_ticket/controller/my_ticket_controller.dart';
import 'package:xanzu/presentation/order_details/controller/order_details_controller.dart';
import 'package:xanzu/presentation/payment_option/controller/payment_option_controller.dart';
import 'package:xanzu/presentation/product/controller/product_controller.dart';
import 'package:xanzu/presentation/profile_screen/controller/profile_controller.dart';
import 'package:xanzu/presentation/profile_settings/controller/profile_settings_controller.dart';
import 'package:xanzu/presentation/settings/controller/app_settings_controller.dart';
import 'package:xanzu/presentation/wishlist/controller/wishlist_controller.dart';

import '../../backend/auth_persist_data.dart';
import '../../backend/public_api.dart';
import '../../backend/secure_api_controller.dart';
import '../../common/controller/country_list_controller/country_list_controller.dart';
import '../../common/controller/registration_field_controller/registration_field_controller.dart';
import '../../common/controller/settings_controller/settings_controller.dart';
import '../../common/controller/user_controller/user_controller.dart';
import '../../presentation/address_book/controller/address_book_controller.dart';
import '../../presentation/all_payment_option/controller/all_payment_option_controller.dart';
import '../../presentation/all_providers/controller/all_providers_controller.dart';
import '../../presentation/authentication/add_new_password/controller/add_new_password_controller.dart';
import '../../presentation/authentication/email_verification/controller/email_verification_otp_controller.dart';
import '../../presentation/authentication/onboarding/controller/onboarding_controller.dart';
import '../../presentation/authentication/signup_step/add_mobile_number/controller/add_mobile_number_controller.dart';
import '../../presentation/authentication/signup_step/verify_phone_otp/controller/verify_otp_controller.dart';
import '../../presentation/authentication/splash/controller/splash_controller.dart';
import '../../presentation/authentication/two_fa_after_login/controller/two_fa_verification_controller.dart';
import '../../presentation/authentication/verify_otp/controller/verify_otp_controller.dart';
import '../../presentation/home/controller/home_controller.dart';
import '../../presentation/kyc/controller/kyc_history_controller.dart';
import '../../presentation/menu/controller/menu_controller.dart';
import '../../presentation/my_order/controller/my_order_controller.dart';
import '../../presentation/popular_brand/controller/popular_brand_controller.dart';
import '../../presentation/product_details/controller/product_details_controller.dart';
import '../../presentation/provider_details/controller/provider_details_controller.dart';
import '../../presentation/referral/controller/freferral_tree_controller.dart';
import '../../presentation/referral/controller/referral_controller.dart';
import '../../presentation/referral/controller/referral_list_controller.dart';
import '../../presentation/settings_password_change/controller/settings_password_change_controller.dart';
import '../../presentation/trending_category/controller/trending_category_controller.dart';
import '../../presentation/virtual_card/controller/virtual_card_controller.dart';
import '../../service/biometric_auth_service.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<SplashController>(
      SplashController(
        authPersistData: Get.find<AuthPersistData>(),
        settingsController: Get.find<SettingsController>(),
        secureApiController: Get.find<SecureApiController>(),
      ),
    );
  }
}

class OnboardingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OnboardingController>(
      () => OnboardingController(publicApi: Get.find<PublicApi>()),
    );
  }
}

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(
      () => LoginController(
        publicApi: Get.find<PublicApi>(),
        authPersistData: Get.find<AuthPersistData>(),
        settingsController: Get.find<SettingsController>(),
        biometricAuthService: Get.find<BiometricAuthService>(),
      ),
    );
  }
}

class ForgotPasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ForgotPasswordController>(
      () => ForgotPasswordController(publicApi: Get.find<PublicApi>()),
    );
  }
}

class VerifyOtpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VerifyOtpController>(
      () => VerifyOtpController(publicApi: Get.find<PublicApi>()),
    );
  }
}

class AddNewPasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddNewPasswordController>(
      () => AddNewPasswordController(publicApi: Get.find<PublicApi>()),
    );
  }
}

class EmailVerificationOtpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EmailVerificationOtpController>(
      () => EmailVerificationOtpController(secureApiController: Get.find()),
    );
  }
}

class AddMobileNumberBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddMobileNumberController>(
      () => AddMobileNumberController(
        countryListController: Get.find<CountryListController>(),
        publicApi: Get.find<PublicApi>(),
      ),
    );
  }
}

class VerifyPhoneOtpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VerifyPhoneOtpController>(
      () => VerifyPhoneOtpController(publicApi: Get.find<PublicApi>()),
    );
  }
}

class PersonalInfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersonalInfoController>(
      () => PersonalInfoController(
        publicApi: Get.find<PublicApi>(),
        settingsController: Get.find<SettingsController>(),
        registerFieldsController: Get.find<RegisterFieldsController>(),
        authPersistData: Get.find<AuthPersistData>(),
      ),
    );
  }
}

class ProfileScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileController>(
      () => ProfileController(
        userController: Get.find<UserController>(),
        settingsController: Get.find<SettingsController>(),
      ),
    );
  }
}

class MenuBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MenuController>(() => MenuController());
  }
}

class AllTransactionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllTransactionController>(
      () => AllTransactionController(
        secureApiController: Get.find<SecureApiController>(),
        homeController: Get.find<HomeController>(),
      ),
    );
  }
}

class AllProvidersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllProvidersController>(
      () => AllProvidersController(publicApi: Get.find<PublicApi>()),
    );
  }
}

class ProviderDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProviderDetailsController>(
      () => ProviderDetailsController(publicApi: Get.find<PublicApi>()),
    );
  }
}

class AddMoneyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddMoneyController>(
      () => AddMoneyController(
        secureApiController: Get.find<SecureApiController>(),
      ),
    );
  }
}

class VirtualCardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VirtualCardController>(
      () => VirtualCardController(
        secureApiController: Get.find<SecureApiController>(),
        settingsController: Get.find<SettingsController>(),
        countryListController: Get.find<CountryListController>(),
      ),
    );
  }
}

class NotificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllNotificationController>(
      () => AllNotificationController(
        secureApiController: Get.find<SecureApiController>(),
      ),
    );
  }
}

class ProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductController>(
      () => ProductController(publicApi: Get.find<PublicApi>()),
    );
  }
}

class ProductDetailsBinding extends Bindings {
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
    Get.lazyPut<ProductDetailsController>(
      () => ProductDetailsController(
        publicApi: Get.find<PublicApi>(),
        userController: Get.find<UserController>(),
        wishlistController: Get.find<WishlistController>(),
        settingsController: Get.find<SettingsController>(),
        homeController: Get.find<HomeController>(),
      ),
    );
  }
}

class SettingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AppSettingsController>(
      () => AppSettingsController(
        settingsController: Get.find<SettingsController>(),
      ),
    );
  }
}

class SettingsPasswordChangeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SettingsPasswordChangeController>(
      () => SettingsPasswordChangeController(
        secureApiController: Get.find<SecureApiController>(),
      ),
    );
  }
}

class ProfileSettingBinding extends Bindings {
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

    Get.lazyPut<ProfileSettingsController>(
      () => ProfileSettingsController(
        secureApiController: Get.find<SecureApiController>(),
        countryListController: Get.find<CountryListController>(),
        registerFieldController: Get.find<RegisterFieldsController>(),
        userController: Get.find<UserController>(),
      ),
    );
  }
}

class KYCBinding extends Bindings {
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

    Get.lazyPut<KycController>(
      () => KycController(
        secureApiController: Get.find<SecureApiController>(),
        userController: Get.find<UserController>(),
      ),
    );
  }
}

class TwoFaVerificationBinding extends Bindings {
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

    Get.lazyPut<TwoFaVerificationController>(
      () => TwoFaVerificationController(
        secureApiController: Get.find<SecureApiController>(),
      ),
    );
  }
}

class KYCHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<KycHistoryController>(
      () => KycHistoryController(
        secureApiController: Get.find<SecureApiController>(),
      ),
    );
  }
}

class TwoFaVerificationOtpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TwoFaVerificationOtpController>(
      () => TwoFaVerificationOtpController(
        secureApiController: Get.find<SecureApiController>(),
      ),
    );
  }
}

class PaymentOptionBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<AddressController>()) {
      Get.lazyPut<AddressController>(
        () => AddressController(
          secureApiController: Get.find<SecureApiController>(),
        ),
        fenix: true,
      );
    }

    Get.lazyPut<PaymentOptionsController>(
      () => PaymentOptionsController(
        settingsController: Get.find<SettingsController>(),
        userController: Get.find<UserController>(),
        secureApiController: Get.find<SecureApiController>(),
        addressController: Get.find<AddressController>(),
      ),
    );
  }
}

class AllPaymentOptionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllPaymentOptionController>(
      () => AllPaymentOptionController(
        secureApiController: Get.find<SecureApiController>(),
      ),
    );
  }
}

class BnplPaymentBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<AddressController>()) {
      Get.lazyPut<AddressController>(
        () => AddressController(
          secureApiController: Get.find<SecureApiController>(),
        ),
        fenix: true,
      );
    }

    if (Get.isRegistered<PaymentOptionsController>()) {
      Get.delete<PaymentOptionsController>(force: true);
    }

    Get.lazyPut<PaymentOptionsController>(
      () => BnplPaymentController(
        settingsController: Get.find<SettingsController>(),
        userController: Get.find<UserController>(),
        secureApiController: Get.find<SecureApiController>(),
        addressController: Get.find<AddressController>(),
      ),
    );

    Get.lazyPut<BnplPaymentController>(
      () => Get.find<PaymentOptionsController>() as BnplPaymentController,
    );
  }
}

class TrendingCategoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TrendingCategoryController>(
      () => TrendingCategoryController(publicApi: Get.find<PublicApi>()),
    );
  }
}

class PopularBrandBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PopularBrandController>(
      () => PopularBrandController(publicApi: Get.find<PublicApi>()),
    );
  }
}

class MyOrderBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyOrderController>(
      () => MyOrderController(
        secureApiController: Get.find<SecureApiController>(),
        homeController: Get.find<HomeController>(),
      ),
    );
  }
}

class OrderDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderDetailsController>(
      () => OrderDetailsController(
        secureApiController: Get.find<SecureApiController>(),
      ),
    );
  }
}

class MyCartBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<CartController>()) {
      Get.lazyPut<CartController>(
        () => CartController(storageService: Get.find()),
      );
    }
  }
}

class WishlistBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<WishlistController>()) {
      Get.lazyPut<WishlistController>(
        () => WishlistController(storageService: Get.find()),
      );
    }
  }
}

class TicketBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyTicketController>(
      () => MyTicketController(
        secureApiController: Get.find<SecureApiController>(),
      ),
    );
  }
}

class ReferralBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReferralController>(
      () => ReferralController(
        secureApiController: Get.find<SecureApiController>(),
      ),
    );
  }
}

class AddressBookBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddressController>(
      () => AddressController(
        secureApiController: Get.find<SecureApiController>(),
      ),
    );
  }
}

class ReferralListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReferralListController>(
      () => ReferralListController(
        secureApiController: Get.find<SecureApiController>(),
      ),
    );
  }
}

class ReferralTreeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReferralTreeController>(
      () => ReferralTreeController(
        secureApiController: Get.find<SecureApiController>(),
      ),
    );
  }
}
