import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:xanzu/backend/public_api.dart';
import 'package:xanzu/common/model/user_response_model.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/presentation/home/model/home_response_model.dart';

import '../../../app/routes/routes.dart';
import '../../../common/controller/settings_controller/settings_controller.dart';
import '../../../common/controller/user_controller/user_controller.dart';
import '../../../utils/snackbar/snackbar_helper.dart';
import '../../product/controller/product_controller.dart';
import '../widgets/coupon_popup_dialog.dart';

class HomeController extends GetxController {
  final PublicApi publicApi;
  final UserController userController;
  final SettingsController settingsController;

  HomeController({
    required this.publicApi,
    required this.userController,
    required this.settingsController,
  });

  final RxString userName = ''.obs;
  final currentPageIndex = 0.obs;

  final RxBool isLoading = false.obs;
  final RxList<Banner> banners = <Banner>[].obs;
  final Rxn<Coupon> coupon = Rxn<Coupon>();
  final RxList<PopularBrand> trendingCategories = <PopularBrand>[].obs;
  final RxList<PopularBrand> popularBrands = <PopularBrand>[].obs;
  final RxList<Provider> providers = <Provider>[].obs;
  final RxList<FlashSaleProduct> flashSaleProducts = <FlashSaleProduct>[].obs;
  final RxList<FlashSaleProduct> trendingProducts = <FlashSaleProduct>[].obs;
  final RxList<FlashSaleProduct> bestSellingProducts = <FlashSaleProduct>[].obs;
  final RxList<FlashSaleProduct> latestProducts = <FlashSaleProduct>[].obs;
  final Rx<FlashSaleMeta> flashSaleMeta = FlashSaleMeta().obs;
  final RxBool isKycBannerVisible = true.obs;
  final List<Worker> _workers = [];
  Future<void>? _refreshFuture;
  final RxBool _couponDialogShown = false.obs;
  String _previousRoute = "";

  @override
  void onInit() {
    super.onInit();
    loadInitialData();
    _syncUserData();
    _workers.add(ever<User?>(userController.user, (_) => _syncUserData()));
    _workers.add(ever<int>(userController.statusCode, (_) => _syncUserData()));
  }

  Future<void> loadHomeData() async {
    isLoading.value = true;
    _couponDialogShown.value = false;
    try {
      final response = await publicApi.getHomeData();
      if (response.status == true) {
        coupon.value = response.data?.coupon;
        banners.assignAll(response.data?.banners ?? []);
        trendingCategories.assignAll(response.data?.trendingCategories ?? []);
        popularBrands.assignAll(response.data?.popularBrands ?? []);
        providers.assignAll(response.data?.providers ?? []);
        flashSaleProducts.assignAll(
          response.data?.products?.flashSaleProducts ?? [],
        );
        trendingProducts.assignAll(
          response.data?.products?.trendingProducts ?? [],
        );
        bestSellingProducts.assignAll(
          response.data?.products?.bestSellingProducts ?? [],
        );
        latestProducts.assignAll(response.data?.products?.latestProducts ?? []);
        flashSaleMeta.value = response.data?.flashSaleMeta ?? FlashSaleMeta();
        _showCouponDialogAfterLoad();
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadInitialData() async {
    await _runRefresh(
      forceHome: true,
      forceUser: !userController.hasCheckedUser.value,
      forceSettings: !settingsController.hasLoadedSettings.value,
    );
  }

  Future<void> refreshOnResume() async {
    await _runRefresh(forceHome: true, forceUser: true, forceSettings: false);
  }

  Future<void> refreshData() async {
    await _runRefresh(forceHome: true, forceUser: true, forceSettings: true);
  }

  Future<void> _runRefresh({
    required bool forceHome,
    required bool forceUser,
    required bool forceSettings,
  }) async {
    if (_refreshFuture != null) {
      await _refreshFuture;
      return;
    }

    _refreshFuture = _refreshInternal(
      forceHome: forceHome,
      forceUser: forceUser,
      forceSettings: forceSettings,
    );
    await _refreshFuture;
    _refreshFuture = null;
  }

  Future<void> _refreshInternal({
    required bool forceHome,
    required bool forceUser,
    required bool forceSettings,
  }) async {
    final tasks = <Future<void>>[];

    if (forceHome) {
      tasks.add(loadHomeData());
    }

    if (forceUser || !userController.hasCheckedUser.value) {
      tasks.add(userController.loadUser(forceRefresh: forceUser));
    }

    tasks.add(settingsController.fetchSettings(forceRefresh: forceSettings));

    await Future.wait([...tasks]);
  }

  @override
  void onClose() {
    for (final worker in _workers) {
      worker.dispose();
    }
    super.onClose();
  }

  /// Kyc Verification
  bool get isLoggedIn => userController.isAuthorized;
  int get kycStatus => userController.user.value?.kyc ?? 0;
  bool get isKycActive => settingsController.isKycVerified.value;
  bool get isBnplActive => userController.user.value?.bnplEligible ?? false;
  bool get isAddMoneyActive => settingsController.isDepositActive.value;
  bool get isAddMoneyKycActive => settingsController.isDepositKycActive.value;
  bool get isPurchaseKycActive => settingsController.isPurchaseKycActive.value;

  bool get kycNotVerified => isKycActive && kycStatus != 1;

  bool get shouldShowKycBanner =>
      isKycBannerVisible.value && (!isLoggedIn || kycNotVerified);

  String get kycBannerTitle =>
      isLoggedIn ? 'home.kycMsg'.trns() : 'home.loginMsg'.trns();

  String get kycBannerActionText =>
      isLoggedIn ? 'home.kyc'.trns() : 'home.login'.trns();

  void hideKycBanner() {
    isKycBannerVisible.value = false;
  }

  void onTapKycBannerAction() {
    if (isLoggedIn) {
      gotoKycVerification();
    } else {
      Get.toNamed(BaseRoute.login);
    }
  }

  /// User Name from userController
  void _syncUserData() {
    if (!userController.isAuthorized || userController.user.value == null) {
      userName.value = '';
      return;
    }

    final firstName = userController.user.value?.firstName?.trim() ?? '';
    final lastName = userController.user.value?.lastName?.trim() ?? '';
    final fullName = '$firstName $lastName'.trim();
    if (fullName.isNotEmpty) {
      userName.value = fullName;
    }
  }

  void copyToClipboard(String referralCode) {
    Clipboard.setData(ClipboardData(text: referralCode));
    Get.back();
    ToastService.showSuccess("home.copied".trns());
  }

  Future<bool> shouldShowCouponDialog() async {
    if (coupon.value == null) return false;

    final prefs = await SharedPreferences.getInstance();
    final lastShownTime = prefs.getInt('coupon_dialog_last_shown');

    if (lastShownTime == null) return true;

    final lastShown = DateTime.fromMillisecondsSinceEpoch(lastShownTime);
    final now = DateTime.now();
    final difference = now.difference(lastShown);

    return difference.inHours >= 24;
  }

  Future<void> saveCouponDialogShownTime() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(
      'coupon_dialog_last_shown',
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  Future<void> _showCouponDialogAfterLoad() async {
    if (_couponDialogShown.value) return;
    _couponDialogShown.value = true;

    await Future.delayed(const Duration(seconds: 3));

    // Check if still on home screen (dashboard)
    if (Get.currentRoute != BaseRoute.dashboard) {
      return;
    }

    if (coupon.value != null) {
      final shouldShow = await shouldShowCouponDialog();

      if (shouldShow && Get.isDialogOpen != true) {
        await saveCouponDialogShownTime();
        Get.dialog(
          CouponDialog(coupon: coupon.value!, controller: this),
          barrierDismissible: false,
        );
      }
    }
  }

  // ------------------------   PAGE INDICATOR ------------------------
  void updatePageIndicator(int index) => currentPageIndex.value = index;

  // on see all
  void onSeeAll(ProductListType type) {
    Get.toNamed(
      BaseRoute.productTypeScreen,
      arguments: {'type': type.apiValue, 'title': type.title},
    );
  }

  Future<void> gotoProfile() async {
    await userController.handleProtectedNavigation(BaseRoute.profileScreen);
  }

  void gotoCartScreen() {
    Get.toNamed(BaseRoute.cart);
  }

  void gotoKycVerification() => Get.toNamed(BaseRoute.kyc);

  void onHomeScreenVisible() {
    if (_previousRoute != BaseRoute.dashboard) {
      _couponDialogShown.value = false;
      _showCouponDialogAfterLoad();
    }
    _previousRoute = BaseRoute.dashboard;
  }
}
