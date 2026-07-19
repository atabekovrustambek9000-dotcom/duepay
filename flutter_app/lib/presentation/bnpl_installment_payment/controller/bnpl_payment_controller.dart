import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:xanzu/app/routes/routes.dart';
import 'package:xanzu/common/widgets/extension/string_extension.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/common/widgets/success_page/common_success_page.dart';
import 'package:xanzu/presentation/my_order/model/all_order_response_model.dart';
import 'package:xanzu/presentation/payment_option/controller/payment_option_controller.dart';
import 'package:xanzu/presentation/payment_option/model/payment_step.dart';

import '../../../common/widgets/webview_screen/webview_screen.dart';
import '../../../utils/snackbar/snackbar_helper.dart';
import '../widgets/payment_summary_screen.dart';

class BnplPaymentController extends PaymentOptionsController {
  final Rx<Order> order = Order().obs;
  final RxnInt selectedInstallmentId = RxnInt();

  BnplPaymentController({
    required super.settingsController,
    required super.userController,
    required super.secureApiController,
    required super.addressController,
  });

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map && args['order'] is Order) {
      order.value = args['order'] as Order;
    }
    _setInitialInstallment();
  }

  List<Installment> get installments =>
      order.value.bnplDetails?.installments ?? const <Installment>[];

  Installment? get nextInstallment {
    for (final installment in installments) {
      if (_isProcessingInstallment(installment.status)) {
        return installment;
      }
      if (!_isPaidInstallment(installment.status)) {
        return installment;
      }
    }
    return installments.isNotEmpty ? installments.first : null;
  }

  Installment? get selectedInstallment {
    final currentId = selectedInstallmentId.value;
    if (currentId == null) {
      return nextInstallment;
    }

    for (final installment in installments) {
      if (installment.id == currentId) {
        return installment;
      }
    }

    return nextInstallment;
  }

  bool get hasPendingInstallment => selectedInstallment != null;

  bool get hasProcessingInstallment {
    return installments.any((item) => _isProcessingInstallment(item.status));
  }

  double get installmentAmount {
    return selectedInstallment?.totalDueAmount ?? 0.0;
  }

  @override
  double get gatewayCharge {
    if (isWalletSelected) return 0.0;

    final method = selectedGatewayMethod.value;
    if (method == null) return 0.0;

    final charge = method.charge ?? 0.0;
    final chargeType = method.chargeType?.trim().toLowerCase();
    if (chargeType == 'percentage') {
      return (charge / 100) * installmentAmount;
    }

    return charge;
  }

  double get totalPayable {
    return installmentAmount + gatewayCharge;
  }

  String get installmentAmountText => _moneyText(installmentAmount);
  @override
  String get gatewayChargeText => _moneyText(gatewayCharge);
  String get totalPayableText => _moneyText(totalPayable);

  String get bnplTitle {
    final productName = order.value.productName ?? '';
    if (productName.isNotEmpty) {
      return productName;
    }
    return order.value.productName ?? '';
  }

  String get bnplSubtitle {
    final totalSplit =
        order.value.bnplDetails?.totalSplit ?? installments.length;
    final totalAmount = order.value.bnplDetails?.totalItemAmount;
    final totalAmountText = totalAmount == null
        ? ''
        : '\$${totalAmount.toStringAsFixed(2)}';

    if (totalSplit > 0 && totalAmountText.isNotEmpty) {
      return '$totalSplit ${'paymentOptions.payments'.trns()} ${'paymentOptions.toTotal'.trns()} $totalAmountText';
    }

    if (totalSplit > 0) {
      return '$totalSplit ${'paymentOptions.payments'.trns()}';
    }

    return '';
  }

  List<PaymentStep> get bnplPaymentSteps {
    return installments.map((installment) {
      final installmentNo = installment.installmentNo ?? 0;
      return PaymentStep(
        title:
            '$installmentNo${_suffix(installmentNo)} ${'paymentOptions.payments'.trns()}',
        date: installment.dueAt ?? '--',
        amount: '\$${(installment.totalDueAmount ?? 0).toStringAsFixed(2)}',
        completed: _isPaidInstallment(installment.status),
      );
    }).toList();
  }

  Future<void> goToPaymentSummary() async {
    final currentOrder = order.value;
    final selectedInstallment = this.selectedInstallment;

    if (currentOrder.orderNumber == null ||
        currentOrder.bnplDetails?.orderItemId == null ||
        selectedInstallment?.id == null) {
      ToastService.showError('paymentOptions.noPayableInstallment'.trns());
      return;
    }

    if (_isProcessingInstallment(selectedInstallment?.status)) {
      ToastService.showError('paymentOptions.processingWait'.trns());
      return;
    }

    if (!isWalletSelected && selectedGatewayMethod.value == null) {
      ToastService.showError('paymentOptions.selectAGateway'.trns());
      return;
    }

    if (!isWalletSelected && hasGatewayFieldOptions) {
      if (!hasSubmittedGatewayFields.value) {
        ToastService.showError('paymentOptions.addGatewayDetails'.trns());
        return;
      }
    }

    await Get.to(() => const BnplPaymentSummaryScreen());
  }

  Future<void> submitBnplPayment() async {
    final currentOrder = order.value;
    final selectedInstallment = this.selectedInstallment;

    if (currentOrder.orderNumber == null ||
        currentOrder.bnplDetails?.orderItemId == null ||
        selectedInstallment?.id == null) {
      ToastService.showError('paymentOptions.noPayableInstallment'.trns());
      return;
    }

    if (_isProcessingInstallment(selectedInstallment?.status)) {
      ToastService.showError('paymentOptions.processingWait'.trns());
      return;
    }

    if (!isWalletSelected && selectedGatewayMethod.value == null) {
      ToastService.showError('paymentOptions.selectAGateway'.trns());
      return;
    }

    if (!isWalletSelected && hasGatewayFieldOptions) {
      if (!hasSubmittedGatewayFields.value) {
        ToastService.showError('paymentOptions.addGatewayDetails'.trns());
        return;
      }
    }

    isSubmittingOrder.value = true;
    await secureApiController.ensureInitialized();

    try {
      final response = await secureApiController.api?.bnplPayment(
        orderNumber: currentOrder.orderNumber!,
        itemsId: currentOrder.bnplDetails!.orderItemId!,
        installmentId: selectedInstallment!.id!,
        paymentMode: isWalletSelected ? 'balance' : 'gateway',
        gatewayCode: isWalletSelected
            ? null
            : selectedGatewayMethod.value?.gatewayCode,
        customFields: isWalletSelected ? const {} : selectedGatewayPayload,
      );

      final isSuccess = response?.status == true || response?.statusCode == 200;

      if (!isSuccess) {
        ToastService.showError(
          response?.message ?? 'paymentOptions.paymentFailed'.trns(),
        );
        return;
      }

      final paymentUrl = response?.data?.paymentUrl?.trim() ?? '';

      if (paymentUrl?.isNotEmpty ?? false) {
        final result = await Get.to<Map<String, dynamic>>(
          () => WebViewScreen(
            paymentUrl: paymentUrl!,
            title: 'paymentOptions.payment'.trns(),
          ),
        );
        if (result != null && result['status'] == true) {
          Get.offAll(
            () => CommonSuccessPage(
              title:
                  result["data"]["message"] ??
                  'paymentOptions.installmentPaidSuccessTitle'.trns(),
              subTitle: 'paymentOptions.installmentPaidSuccessSubtitle'.trns(),
              status: 'success',
              onPressed: () =>
                  Get.offAllNamed(BaseRoute.myOrder, arguments: true),
            ),
          );
        } else {
          ToastService.showError('paymentOptions.paymentIncomplete'.trns());
          // Get.back();
        }
      } else {
        Get.offAll(
          () => CommonSuccessPage(
            title:
                response?.message ??
                'paymentOptions.installmentPaidSuccessTitle'.trns(),
            subTitle: 'paymentOptions.installmentPaidSuccessSubtitle'.trns(),
            status: 'success',
            onPressed: () =>
                Get.offAllNamed(BaseRoute.myOrder, arguments: true),
          ),
        );
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('BNPL payment error: $e');
      }
    } finally {
      isSubmittingOrder.value = false;
    }
  }

  bool _isPaidInstallment(String? status) {
    final normalizedStatus = status?.trim().toLowerCase();
    return normalizedStatus == 'paid' ||
        normalizedStatus == 'completed' ||
        normalizedStatus == 'success' ||
        normalizedStatus == 'payment_success';
  }

  bool isPaidInstallment(String? status) {
    return _isPaidInstallment(status);
  }

  bool isProcessingInstallment(String? status) {
    return _isProcessingInstallment(status);
  }

  void _setInitialInstallment() {
    selectedInstallmentId.value = nextInstallment?.id;
  }

  bool _isProcessingInstallment(String? status) {
    final normalizedStatus = status?.trim().toLowerCase();
    return normalizedStatus == 'processing';
  }

  String _suffix(int number) {
    if (number % 100 >= 11 && number % 100 <= 13) {
      return 'th';
    }

    switch (number % 10) {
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

  String _moneyText(double amount) {
    return '\$${amount.toPriceText()}';
  }
}
