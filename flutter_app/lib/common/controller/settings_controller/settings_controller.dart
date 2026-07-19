import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../backend/public_api.dart';
import '../../model/settings_model.dart';

class SettingsController extends GetxService {
  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  final PublicApi publicApi;

  SettingsController({required this.publicApi});

  RxBool isLoading = false.obs;
  RxBool hasLoadedSettings = false.obs;
  RxList<Setting> settings = <Setting>[].obs;
  RxString siteName = ''.obs;
  RxString siteLogo = ''.obs;
  RxString termsConditions = ''.obs;
  RxString privacyPolicy = ''.obs;
  RxString sideCurrency = ''.obs;
  RxString currencySymbol = ''.obs;
  RxString splitMessage = ''.obs;
  RxString shippingCharge = ''.obs;
  RxString shippingChargeType = ''.obs;
  RxBool isBnplTakeInitialPayment = false.obs;
  RxBool isEmailVerified = false.obs;
  RxBool isDepositActive = false.obs;
  RxBool isDepositKycActive = false.obs;
  RxBool isPurchaseKycActive = false.obs;
  RxBool isReferralActive = false.obs;
  RxBool isUserReward = false.obs;
  RxBool isTicketActive = false.obs;
  RxBool isFaVerified = false.obs;
  RxBool isKycVerified = false.obs;

  //kyc variables
  RxBool kycDeposit = false.obs;
  RxBool kycWithdraw = false.obs;
  RxBool kycWallet = false.obs;
  RxBool kycMining = false.obs;
  RxBool sendMoneyStatus = false.obs;

  // Key Variable
  static const String currentEmailKey = 'current_email';
  static const String logInCurrentStateKey = "login_current_state";
  static const String currentBiometricKey = 'current_biometric';
  static const String currentEmailVerifiedKey = 'current_email_verified';
  static const String currentSetUpPasswordKey = 'current_set_up_password';
  static const String currentBonusShowKey = 'current_bonus_pop_up_shown';
  static const String currentPasswordKey = 'current_password';
  static const String currentLanguageLocaleKey = 'current_locale';
  static const String currentFcmTokenKey = 'current_fcm_token';

  // Current Value Variable
  final Rx<String?> currentLanguageLocale = Rx<String?>(null);
  final Rx<String?> currentEmail = Rx<String?>(null);
  final Rx<String?> currentPassword = Rx<String?>(null);
  final Rx<String?> logInCurrentState = Rx<String?>(null);
  final Rx<bool?> currentBiometric = Rx<bool?>(null);
  final Rx<bool?> currentEmailVerified = Rx<bool?>(null);
  final Rx<bool?> currentSetUpPassword = Rx<bool?>(null);
  final Rx<bool?> currentBonusShow = Rx<bool?>(null);
  final Rx<String?> currentFcmToken = Rx<String?>(null);
  final RxMap<String, String> appSettings = <String, String>{}.obs;
  Future<void>? _fetchSettingsFuture;

  // Saved Language Locale Current State Function
  Future<bool> saveLanguageLocaleCurrentState(String locale) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    currentLanguageLocale.value = locale;
    return await prefs.setString(currentLanguageLocaleKey, locale);
  }

  // Get Language Locale Current State Function
  static Future<String?> getLanguageLocaleCurrentState() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(currentLanguageLocaleKey);
  }

  // Saved User Login Current State Function
  Future<bool> saveLoginCurrentState(String loginState) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    logInCurrentState.value = loginState;
    return await prefs.setString(logInCurrentStateKey, loginState);
  }

  // Get User Login Current State Function
  static Future<String?> getLoginCurrentState() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(logInCurrentStateKey);
  }

  // Saved User Email Function
  Future<bool> saveLoggedInUserEmail(String email) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    currentEmail.value = email;
    return await prefs.setString(currentEmailKey, email);
  }

  // Get User Email Function
  static Future<String?> getLoggedInUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(currentEmailKey);
  }

  static Future<bool> deleteLoggedInUserEmail() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return await prefs.remove(currentEmailKey);
  }

  // Saved Logged In User Password
  Future<bool> saveLoggedInUserPassword(String password) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    currentPassword.value = password;
    await prefs.remove(currentPasswordKey);
    await _secureStorage.write(key: currentPasswordKey, value: password);
    return true;
  }

  // Get Logged In User Password
  static Future<String?> getLoggedInUserPassword() async {
    return await _secureStorage.read(key: currentPasswordKey);
  }

  static Future<bool> deleteLoggedInUserPassword() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await _secureStorage.delete(key: currentPasswordKey);
    await prefs.remove(currentPasswordKey);
    return true;
  }

  // Saved Biometric Enable Or Disable
  Future<bool> saveBiometricEnableOrDisable(bool biometric) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    currentBiometric.value = biometric;
    return await prefs.setBool(currentBiometricKey, biometric);
  }

  // Get Biometric Enable Or Disable
  static Future<bool?> getBiometricEnableOrDisable() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(currentBiometricKey);
  }

  // Saved Email Verified State
  Future<bool> saveEmailVerified(bool isEmailVerified) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    currentEmailVerified.value = isEmailVerified;
    return await prefs.setBool(currentEmailVerifiedKey, isEmailVerified);
  }

  // Get Email Verified State
  static Future<bool?> getEmailVerified() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(currentEmailVerifiedKey);
  }

  // Saved Set Up Password State
  Future<bool> saveSetUpPassword(bool isSetUpPassword) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    currentSetUpPassword.value = isSetUpPassword;
    return await prefs.setBool(currentSetUpPasswordKey, isSetUpPassword);
  }

  // Get Set Up Password State
  static Future<bool?> getSetUpPassword() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(currentSetUpPasswordKey);
  }

  // Saved Bonus Pop Up Show (User Specific)
  Future<bool> saveBonusPopUpShow(String email, bool bonus) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final key = '${currentBonusShowKey}_$email';
    currentBonusShow.value = bonus;
    return await prefs.setBool(key, bonus);
  }

  // Get Bonus Pop Up Show (User Specific)
  static Future<bool?> getBonusPopUpShow(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final key = '${currentBonusShowKey}_$email';
    return prefs.getBool(key);
  }

  Future<void> fetchSettings({bool forceRefresh = false}) async {
    if (_fetchSettingsFuture != null) {
      await _fetchSettingsFuture;
      return;
    }

    if (hasLoadedSettings.value && !forceRefresh) {
      return;
    }

    _fetchSettingsFuture = _fetchSettingsInternal();
    await _fetchSettingsFuture;
    _fetchSettingsFuture = null;
  }

  Future<void> _fetchSettingsInternal() async {
    isLoading.value = true;
    try {
      final response = await publicApi.getSettings();
      if (response.status == true) {
        settings.value = response.data ?? [];
        _updateCurrencySettings(response.data ?? []);
        hasLoadedSettings.value = true;
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint("Error: $e");
      }
    } finally {
      isLoading.value = false;
    }
  }

  void _updateCurrencySettings(List<Setting> settings) {
    for (final setting in settings) {
      if (setting.name == 'site_title') {
        siteName.value = setting.value ?? '';
      }
      if (setting.name == 'site_logo') {
        siteLogo.value = setting.value ?? '';
      }
      if (setting.name == 'terms-and-conditions') {
        termsConditions.value = setting.value ?? '';
      }
      if (setting.name == 'privacy-policy') {
        privacyPolicy.value = setting.value ?? '';
      }
      if (setting.name == 'site_currency') {
        sideCurrency.value = setting.value ?? '';
      }
      if (setting.name == 'currency_symbol') {
        currencySymbol.value = setting.value ?? '';
      }
      if (setting.name == 'email_verification') {
        isEmailVerified.value = setting.value == '1' ? true : false;
      }
      if (setting.name == 'fa_verification') {
        isFaVerified.value = setting.value == '1' ? true : false;
      }
      if (setting.name == 'kyc_verification') {
        isKycVerified.value = setting.value == '1' ? true : false;
      }
      if (setting.name == 'buyer_deposit') {
        isDepositActive.value = setting.value == '1' ? true : false;
      }
      if (setting.name == 'kyc_buyer_deposit') {
        isDepositKycActive.value = setting.value == '1' ? true : false;
      }
      if (setting.name == 'kyc_purchase') {
        isPurchaseKycActive.value = setting.value == '1' ? true : false;
      }
      if (setting.name == 'user_ticket') {
        isTicketActive.value = setting.value == '1' ? true : false;
      }
      if (setting.name == 'sign_up_referral') {
        isReferralActive.value = setting.value == '1' ? true : false;
      }
      if (setting.name == 'user_reward') {
        isUserReward.value = setting.value == '1' ? true : false;
      }
      if (setting.name == 'transfer_status') {
        sendMoneyStatus.value = setting.value == '1' ? true : false;
      }
      if (setting.name == 'split_message') {
        splitMessage.value = setting.value ?? '';
      }
      if (setting.name == 'shipping_charge') {
        shippingCharge.value = setting.value ?? '';
      }
      if (setting.name == 'shipping_charge_type') {
        shippingChargeType.value = setting.value ?? '';
      }
      if (setting.name == 'bnpl_take_initial_installment') {
        isBnplTakeInitialPayment.value = setting.value == '1' ? true : false;
      }
    }
  }
}
