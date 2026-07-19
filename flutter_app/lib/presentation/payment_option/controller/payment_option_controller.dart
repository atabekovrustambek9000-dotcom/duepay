import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' hide Split;
import 'package:get/get.dart';
import 'package:xanzu/common/controller/user_controller/user_controller.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/presentation/address_book/controller/address_book_controller.dart';
import 'package:xanzu/presentation/address_book/model/address_model.dart';
import 'package:xanzu/presentation/address_book/widgets/add_new_address_screen.dart';

import '../../../backend/secure_api_controller.dart';
import '../../../common/controller/settings_controller/settings_controller.dart';
import '../../../utils/snackbar/snackbar_helper.dart';
import '../../add_money/model/add_money_method_response_model.dart';
import '../../all_payment_option/controller/all_payment_option_controller.dart';
import '../../all_payment_option/model/split_response_model.dart' hide Data;
import '../helper/payment_gateway_field_helper.dart';
import '../helper/payment_option_argument_parser.dart';
import '../helper/payment_option_coupon_helper.dart';
import '../helper/payment_option_submit_helper.dart';
import '../helper/payment_option_summary_helper.dart';
import '../model/order_now_request_model.dart';
import '../model/coupon_response_model.dart';
import '../model/payment_step.dart';
import '../widgets/gateway_fields_bottom_sheet.dart';
import '../widgets/order_summary_screen.dart';

class PaymentOptionsController extends GetxController {
  final SettingsController settingsController;
  final UserController userController;
  final SecureApiController secureApiController;
  final AddressController addressController;

  PaymentOptionsController({
    required this.settingsController,
    required this.userController,
    required this.secureApiController,
    required this.addressController,
  });

  var isExpanded = true.obs;
  var isExpandedGateway = false.obs;
  final selectedMethod = 'wallet'.obs;
  final selectedStep = 0.obs;
  final isBnpl = false.obs;
  final Rxn<Split> selectedSplit = Rxn<Split>();
  final RxBool isLoadingGateways = false.obs;
  final RxBool isSavingGatewayFields = false.obs;
  final RxBool isSubmittingOrder = false.obs;
  final RxBool hasSubmittedGatewayFields = false.obs;
  final RxList<AddMoneyMethod> gatewayMethods = <AddMoneyMethod>[].obs;
  final Rxn<AddMoneyMethod> selectedGatewayMethod = Rxn<AddMoneyMethod>();
  final sourceArguments = <String, dynamic>{}.obs;
  final RxDouble amount = 0.0.obs;
  final RxDouble deliveryChargeAmount = 0.0.obs;
  final RxDouble productPriceAmount = 0.0.obs;
  final gatewayFieldFormKey = GlobalKey<FormState>();
  final Map<String, TextEditingController> dynamicTextControllers = {};
  final RxMap<String, File> dynamicPickedFiles = <String, File>{}.obs;
  final RxMap<String, String?> dynamicFileErrors = <String, String?>{}.obs;
  final couponController = TextEditingController();
  final checkoutItems = <OrderNowItem>[].obs;
  final Rxn<AddressModel> selectedShippingAddress = Rxn<AddressModel>();
  final RxBool canApplyCoupon = false.obs;
  final RxBool isApplyingCoupon = false.obs;
  final Rxn<Data> appliedCoupon = Rxn<Data>();

  @override
  void onInit() {
    super.onInit();
    _resolveArguments(Get.arguments);
    onCouponChanged(couponController.text);
    ever<List<AddressModel>>(addressController.addresses, (_) {
      _syncSelectedShippingAddress();
    });
    _syncSelectedShippingAddress();
    fetchGatewayMethods();
  }

  @override
  void onClose() {
    _disposeDynamicControllers();
    couponController.dispose();
    super.onClose();
  }

  void goToShipping() => selectedStep.value = 0;
  void goToPayment() {
    if (!_hasValidShippingAddress()) {
      ToastService.showError('paymentOptions.selectAddress'.trns());
      return;
    }
    selectedStep.value = 1;
  }

  void toggleExpand() => isExpanded.value = !isExpanded.value;
  void toggleExpandGateway() =>
      isExpandedGateway.value = !isExpandedGateway.value;

  bool get shouldShowSplitPaymentCard => isBnpl.value;

  bool get shouldShowDeductionWarning {
    return isBnpl.value && settingsController.isBnplTakeInitialPayment.value;
  }

  bool get shouldShowPaymentMethodAndGateway {
    return !isBnpl.value;
  }

  bool get isWalletSelected => selectedMethod.value == 'wallet';

  bool get hasGatewayFieldOptions {
    final method = selectedGatewayMethod.value;
    return method?.fieldOptions?.isNotEmpty == true;
  }

  String get splitTitle {
    final split = selectedSplit.value;
    if (split?.headerText?.isNotEmpty == true) {
      return split!.headerText!;
    }

    final count = paymentSteps.length;
    if (count > 0) {
      return '${'paymentOptions.splitIn'.trns()} $count';
    }

    return 'paymentOptions.splitPaymentTitle'.trns();
  }

  String get splitSubtitle {
    final split = selectedSplit.value;
    final planText = split?.planText?.trim() ?? '';
    final amountText = split?.amountText?.trim() ?? '';

    if (planText.isNotEmpty && amountText.isNotEmpty) {
      return '$planText ${'paymentOptions.toTotal'.trns()} $amountText';
    }

    if (split?.subtitle?.isNotEmpty == true) {
      return split!.subtitle!;
    }

    return '';
  }

  List<PaymentStep> get paymentSteps {
    final installments = selectedSplit.value?.installments ?? [];

    return installments.map((installment) {
      return PaymentStep(
        title:
            installment.title ??
            '${installment.installmentNo ?? 0}${_suffix(installment.installmentNo)} ${'paymentOptions.payment'.trns()}',
        date: installment.displayDueDate ?? installment.dueAt ?? '--',
        amount: _moneyText(installment.totalDueAmount),
        completed: _isCompletedInstallment(
          installment.installmentNo == 1 ? "paid" : installment.status,
        ),
      );
    }).toList();
  }

  String get walletBalance {
    final balance = userController.user.value?.balance ?? "0.0";
    return balance;
  }

  PaymentOptionSummaryHelper get summaryHelper => PaymentOptionSummaryHelper(
    sourceArguments: sourceArguments,
    amount: amount.value,
    initialDeliveryCharge: deliveryChargeAmount.value,
    productPrice: productPriceAmount.value,
    isBnpl: isBnpl.value,
    selectedSplit: selectedSplit.value,
    isWalletSelected: isWalletSelected,
    selectedGatewayMethod: selectedGatewayMethod.value,
    selectedShippingAddress: selectedShippingAddress.value,
    appliedCoupon: appliedCoupon.value,
  );

  String get summaryDate => summaryHelper.summaryDate;
  String get summaryProductName => summaryHelper.summaryProductName;
  String get summaryQuantity => summaryHelper.summaryQuantity;
  String get summaryBnplPaymentLabel => summaryHelper.summaryBnplPaymentLabel;
  String get summaryBnplPaymentDate => summaryHelper.summaryBnplPaymentDate;
  String get summaryPaymentMethod => summaryHelper.summaryPaymentMethod;
  String get summaryNumber => summaryHelper.summaryNumber;
  String get summaryAddress => summaryHelper.summaryAddress;
  double get orderAmount => summaryHelper.orderAmount;
  double get bnplFee => summaryHelper.bnplFee;
  double get bnplPayableAmount => summaryHelper.bnplPayableAmount;
  double get deliveryCharge => summaryHelper.deliveryCharge;
  double get gatewayCharge => summaryHelper.gatewayCharge;
  double get couponDiscount => summaryHelper.couponDiscount;
  double get discountedOrderAmount => summaryHelper.discountedOrderAmount;
  double get summaryTotal => summaryHelper.summaryTotal;
  String get summaryTotalText => summaryHelper.summaryTotalText;
  String get orderAmountText => summaryHelper.orderAmountText;
  String get couponDiscountText => summaryHelper.couponDiscountText;
  String get discountedOrderAmountText =>
      summaryHelper.discountedOrderAmountText;
  String get bnplFeeText => summaryHelper.bnplFeeText;
  String get deliveryChargeText => summaryHelper.deliveryChargeText;
  String get bnplPayableAmountText => summaryHelper.bnplPayableAmountText;
  String get gatewayChargeText => summaryHelper.gatewayChargeText;
  bool get shouldShowGatewayCharge => !isBnpl.value && gatewayCharge > 0;
  bool get shouldShowCouponDiscount => couponDiscount > 0;

  PaymentGatewayFieldHelper get gatewayFieldHelper => PaymentGatewayFieldHelper(
    dynamicTextControllers: dynamicTextControllers,
    dynamicPickedFiles: dynamicPickedFiles,
    dynamicFileErrors: dynamicFileErrors,
  );

  PaymentOptionCouponHelper get couponHelper =>
      PaymentOptionCouponHelper(secureApiController: secureApiController);

  Future<void> goToOrderSummary() async {
    if (!_hasValidShippingAddress()) {
      selectedStep.value = 0;
      ToastService.showError('paymentOptions.completeAddress'.trns());
      return;
    }

    if (!isBnpl.value &&
        !isWalletSelected &&
        selectedGatewayMethod.value == null) {
      ToastService.showError('paymentOptions.selectGateway'.trns());
      return;
    }

    if (!isBnpl.value && !isWalletSelected && hasGatewayFieldOptions) {
      if (!hasSubmittedGatewayFields.value) {
        ToastService.showError('paymentOptions.addGatewayDetails'.trns());
        return;
      }
    }

    await Get.to(() => const OrderSummaryScreen());
  }

  Future<void> fetchGatewayMethods() async {
    if (isBnpl.value) return;
    isLoadingGateways.value = true;
    await secureApiController.ensureInitialized();
    try {
      final response = await secureApiController.api?.getAddMoneyMethod(
        kycKey: "kyc_purchase",
      );
      gatewayMethods.assignAll(response?.data ?? const []);
    } catch (e) {
      gatewayMethods.clear();
    } finally {
      isLoadingGateways.value = false;
    }
  }

  void selectWallet() {
    selectedMethod.value = 'wallet';
    selectedGatewayMethod.value = null;
    hasSubmittedGatewayFields.value = false;
    _resetDynamicFields();
  }

  Future<void> selectGateway(AddMoneyMethod method) async {
    final isSameGateway = selectedGatewayMethod.value?.id == method.id;
    selectedMethod.value = 'gateway';
    if (!isSameGateway) {
      selectedGatewayMethod.value = method;
      hasSubmittedGatewayFields.value = false;
      _initializeDynamicFields(method);
    }

    if (method.fieldOptions?.isNotEmpty == true) {
      await Get.bottomSheet(
        GatewayFieldsBottomSheet(method: method),
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
      );
    }
  }

  void clearSelectedGateway() {
    selectedGatewayMethod.value = null;
    hasSubmittedGatewayFields.value = false;
    _resetDynamicFields();
    selectedMethod.value = 'wallet';
  }

  Future<void> pickGatewayFile(String fieldName) async {
    final result = await FilePicker.platform.pickFiles(withData: false);
    if (result != null && result.files.single.path != null) {
      dynamicPickedFiles[fieldName] = File(result.files.single.path!);
      dynamicFileErrors[fieldName] = null;
    }
  }

  Future<bool> submitGatewayFields() async {
    final isFormValid = gatewayFieldFormKey.currentState?.validate() ?? false;
    final areFilesValid = _validateRequiredFiles();

    if (!isFormValid || !areFilesValid) {
      return false;
    }

    isSavingGatewayFields.value = true;
    await Future.delayed(const Duration(milliseconds: 120));
    isSavingGatewayFields.value = false;
    hasSubmittedGatewayFields.value = true;
    Get.back();
    return true;
  }

  Map<String, dynamic> get selectedGatewayPayload {
    return gatewayFieldHelper.buildSelectedGatewayPayload();
  }

  Future<void> openAddAddressScreen() async {
    final previousIds = addressController.addresses
        .map((item) => item.id)
        .whereType<int>()
        .toSet();

    addressController.resetForm();
    await Get.to(() => AddNewAddressScreen(controller: addressController));
    await addressController.loadAddresses();

    final updatedAddresses = addressController.addresses;
    final newAddress = updatedAddresses.cast<AddressModel?>().firstWhere(
      (item) => item?.id != null && !previousIds.contains(item!.id),
      orElse: () => null,
    );

    if (newAddress != null) {
      selectedShippingAddress.value = newAddress;
      return;
    }

    _syncSelectedShippingAddress();
  }

  void selectShippingAddress(AddressModel address) {
    selectedShippingAddress.value = address;
  }

  Future<void> submitOrder() async {
    if (checkoutItems.isEmpty) {
      ToastService.showError('paymentOptions.noProductSelected'.trns());
      return;
    }

    if (!_hasValidShippingAddress()) {
      selectedStep.value = 0;
      ToastService.showError('paymentOptions.completeAddress'.trns());
      return;
    }

    if (!isBnpl.value &&
        !isWalletSelected &&
        selectedGatewayMethod.value == null) {
      ToastService.showError('paymentOptions.selectGateway'.trns());
      return;
    }

    if (!isBnpl.value && !isWalletSelected && hasGatewayFieldOptions) {
      if (!hasSubmittedGatewayFields.value) {
        ToastService.showError('paymentOptions.addGatewayDetails'.trns());
        return;
      }
    }

    final request = PaymentOptionSubmitHelper.buildOrderRequest(
      checkoutItems: checkoutItems.toList(),
      shippingAddress: selectedShippingAddress.value!,
      couponCode: couponController.text,
      isBnpl: isBnpl.value,
      selectedSplit: selectedSplit.value,
      isWalletSelected: isWalletSelected,
      selectedGatewayMethod: selectedGatewayMethod.value,
      selectedGatewayPayload: selectedGatewayPayload,
    );

    isSubmittingOrder.value = true;
    await secureApiController.ensureInitialized();
    try {
      final response = await secureApiController.api?.orderNow(
        request: request,
      );
      final isSuccess = PaymentOptionSubmitHelper.isSuccessResponse(response);

      if (isSuccess) {
        await PaymentOptionSubmitHelper.handleSuccessfulOrder(response);
        return;
      }

      ToastService.showError(response?.message ?? '');
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Order submission error: $e');
      }
    } finally {
      isSubmittingOrder.value = false;
    }
  }

  void onCouponChanged(String value) {
    final normalizedValue = value.trim();
    canApplyCoupon.value = normalizedValue.isNotEmpty;

    final currentAppliedCode = appliedCoupon.value?.code?.trim() ?? '';
    if (currentAppliedCode.isNotEmpty &&
        currentAppliedCode.toLowerCase() != normalizedValue.toLowerCase()) {
      appliedCoupon.value = null;
      if (isBnpl.value) {
        _restoreBnplSplitWithoutCoupon();
      }
    }
  }

  Future<void> applyCoupon() async {
    final couponCode = couponController.text.trim();
    if (couponCode.isEmpty || isApplyingCoupon.value) {
      return;
    }

    isApplyingCoupon.value = true;
    try {
      final response = await couponHelper.fetchCouponData(
        couponCode: couponCode,
      );

      final couponData = response?.data;
      final isValid =
          response?.status == true &&
          couponData != null &&
          couponData.isValid == true;

      if (isValid) {
        if (isBnpl.value) {
          final isSplitUpdated = await _applyCouponToBnplSplit(
            couponData: couponData,
            couponCode: couponCode,
          );

          if (!isSplitUpdated) {
            appliedCoupon.value = null;
            ToastService.showError(
              response?.message ??
                  'paymentOptions.unableToUpdateSplitPayment'.trns(),
            );
            return;
          }
        }

        appliedCoupon.value = couponData;
        ToastService.showSuccess(
          response?.message ?? 'paymentOptions.couponApplied'.trns(),
        );
        return;
      }

      appliedCoupon.value = null;
      ToastService.showError(
        response?.message ?? 'paymentOptions.invalidCoupon'.trns(),
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      isApplyingCoupon.value = false;
    }
  }

  // BNPL split plans depend on the payable amount, so after a valid coupon
  // we reload the split data with the discounted amount and keep the selection in sync.
  Future<bool> _applyCouponToBnplSplit({
    required Data couponData,
    required String couponCode,
  }) async {
    final discountedAmount = _discountedAmountForCoupon(couponData);
    if (discountedAmount <= 0) {
      return false;
    }

    final splitController = _findSplitController();
    if (splitController == null) {
      return false;
    }

    await splitController.loadSplit(
      overrideAmount: discountedAmount,
      couponCode: couponCode,
    );

    selectedSplit.value = splitController.selectedSplit.value;
    return selectedSplit.value != null;
  }

  void _restoreBnplSplitWithoutCoupon() {
    final splitController = _findSplitController();
    if (splitController == null) {
      return;
    }

    splitController
        .loadSplit(overrideAmount: amount.value, couponCode: '')
        .then((_) {
          selectedSplit.value = splitController.selectedSplit.value;
        });
  }

  AllPaymentOptionController? _findSplitController() {
    if (!Get.isRegistered<AllPaymentOptionController>()) {
      return null;
    }

    return Get.find<AllPaymentOptionController>();
  }

  double _discountedAmountForCoupon(Data couponData) {
    final couponBaseAmount = _couponBaseAmount;
    final discountValue =
        double.tryParse(couponData.discountValue?.trim() ?? '') ?? 0.0;
    if (discountValue <= 0) {
      return couponBaseAmount + _bnplDeliveryChargeAmount;
    }

    final discountType = couponData.discountType?.trim().toLowerCase();
    final couponDiscount = discountType == 'percentage'
        ? (discountValue / 100) * couponBaseAmount
        : discountValue;

    final normalizedDiscount = couponDiscount.clamp(0.0, couponBaseAmount);
    final discountedProductAmount = (couponBaseAmount - normalizedDiscount)
        .clamp(0.0, couponBaseAmount);

    return discountedProductAmount + _bnplDeliveryChargeAmount;
  }

  void _resolveArguments(dynamic args) {
    final parsedArguments = PaymentOptionArgumentParser.parse(args);
    sourceArguments.assignAll(parsedArguments.sourceArguments);
    amount.value = parsedArguments.amount;
    deliveryChargeAmount.value = parsedArguments.deliveryCharge;
    productPriceAmount.value = parsedArguments.productPrice;
    isBnpl.value = parsedArguments.isBnpl;
    selectedSplit.value = parsedArguments.selectedSplit;
    checkoutItems.assignAll(parsedArguments.checkoutItems);
  }

  double get _couponBaseAmount {
    if (isBnpl.value && productPriceAmount.value > 0) {
      return productPriceAmount.value;
    }

    return amount.value;
  }

  double get _bnplDeliveryChargeAmount {
    if (!isBnpl.value) {
      return deliveryChargeAmount.value;
    }

    if (productPriceAmount.value <= 0) {
      return 0.0;
    }

    return (amount.value - productPriceAmount.value).clamp(0.0, amount.value);
  }

  bool _isCompletedInstallment(String? status) {
    return status == 'paid' ||
        status == 'completed' ||
        status == 'success' ||
        status == 'payment_success';
  }

  String _moneyText(double? amount) {
    if (amount == null) {
      return '\$0.00';
    }

    return '\$${amount.toStringAsFixed(2)}';
  }

  String _suffix(int? number) {
    switch (number) {
      case 1:
        return 'st';
      case 2:
        return 'nd';
      case 3:
        return 'rd';
      default:
        return 'th';
    }
  }

  void _initializeDynamicFields(AddMoneyMethod method) {
    gatewayFieldHelper.initializeDynamicFields(method);
  }

  void _resetDynamicFields() {
    gatewayFieldHelper.resetDynamicFields();
  }

  void _disposeDynamicControllers() {
    gatewayFieldHelper.disposeDynamicControllers();
  }

  bool _validateRequiredFiles() {
    return gatewayFieldHelper.validateRequiredFiles(
      selectedGatewayMethod.value,
    );
  }

  bool _hasValidShippingAddress() {
    return selectedShippingAddress.value != null;
  }

  void _syncSelectedShippingAddress() {
    final addresses = addressController.addresses;
    if (addresses.isEmpty) {
      selectedShippingAddress.value = null;
      return;
    }

    final currentId = selectedShippingAddress.value?.id;
    if (currentId == null) {
      selectedShippingAddress.value = addresses.first;
      return;
    }

    final matched = addresses.cast<AddressModel?>().firstWhere(
      (item) => item?.id == currentId,
      orElse: () => null,
    );

    selectedShippingAddress.value = matched ?? addresses.first;
  }
}
