import 'package:intl/intl.dart';
import 'package:xanzu/common/widgets/extension/string_extension.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../add_money/model/add_money_method_response_model.dart';
import '../../address_book/model/address_model.dart';
import '../../all_payment_option/model/split_response_model.dart' hide Data;
import '../model/coupon_response_model.dart';

class PaymentOptionSummaryHelper {
  final Map<String, dynamic> sourceArguments;
  final double amount;
  final double initialDeliveryCharge;
  final double productPrice;
  final bool isBnpl;
  final Split? selectedSplit;
  final bool isWalletSelected;
  final AddMoneyMethod? selectedGatewayMethod;
  final AddressModel? selectedShippingAddress;
  final Data? appliedCoupon;

  PaymentOptionSummaryHelper({
    required this.sourceArguments,
    required this.amount,
    required this.initialDeliveryCharge,
    required this.productPrice,
    required this.isBnpl,
    required this.selectedSplit,
    required this.isWalletSelected,
    required this.selectedGatewayMethod,
    required this.selectedShippingAddress,
    required this.appliedCoupon,
  });

  String get summaryDate => DateFormat('dd MMMM yyyy').format(DateTime.now());

  String get summaryProductName {
    final firstItem = _firstCheckoutItem;
    if (firstItem is Map &&
        (firstItem['title']?.toString().trim().isNotEmpty ?? false)) {
      return firstItem['title'].toString().trim();
    }
    return 'paymentOptions.productFallback'.trns();
  }

  String get summaryQuantity {
    final firstItem = _firstCheckoutItem;
    if (firstItem is Map) {
      return firstItem['quantity']?.toString() ??
          'paymentOptions.defaultQuantity'.trns();
    }
    return 'paymentOptions.defaultQuantity'.trns();
  }

  String get summaryBnplPaymentLabel {
    if (selectedSplit?.planText?.trim().isNotEmpty == true) {
      return selectedSplit!.planText!.trim();
    }

    final totalInstallments = selectedSplit?.installments?.length ?? 0;
    if (totalInstallments > 0) {
      return '$totalInstallments ${'paymentOptions.payment'.trns()}';
    }

    return '--';
  }

  String get summaryBnplPaymentDate {
    final installment = currentBnplInstallment;
    return installment?.displayDueDate?.trim().isNotEmpty == true
        ? installment!.displayDueDate!.trim()
        : installment?.dueAt?.trim().isNotEmpty == true
        ? installment!.dueAt!.trim()
        : '--';
  }

  String get summaryPaymentMethod {
    if (isWalletSelected) {
      return 'paymentOptions.mainWallet'.trns();
    }

    return selectedGatewayMethod?.name ?? 'paymentOptions.gateway'.trns();
  }

  String get summaryNumber {
    return selectedShippingAddress?.phone.trim().isNotEmpty == true
        ? selectedShippingAddress!.phone.trim()
        : '--';
  }

  String get summaryAddress {
    final address = selectedShippingAddress;
    if (address == null) return '--';

    final parts = [
      address.city.trim(),
      address.state.trim(),
      address.address.trim(),
    ].where((item) => item.isNotEmpty).toList();

    if (parts.isEmpty) return '--';
    return parts.join(', ');
  }

  double get orderAmount {
    if (isBnpl && productPrice > 0) {
      return productPrice;
    }

    return amount;
  }

  bool get hasValidCoupon => appliedCoupon?.isValid == true;

  double get couponDiscount {
    if (!hasValidCoupon) return 0.0;

    final discountValue =
        double.tryParse(appliedCoupon?.discountValue?.trim() ?? '') ?? 0.0;
    if (discountValue <= 0) return 0.0;

    final discountType = appliedCoupon?.discountType?.trim().toLowerCase();
    if (discountType == 'percentage') {
      return ((discountValue / 100) * orderAmount).clamp(0.0, orderAmount);
    }

    return discountValue.clamp(0.0, orderAmount);
  }

  double get discountedOrderAmount =>
      (orderAmount - couponDiscount).clamp(0.0, orderAmount);

  double get bnplFee {
    if (!isBnpl) return 0.0;
    return currentBnplInstallment?.interestAmount ?? 0.0;
  }

  double get bnplPayableAmount {
    if (!isBnpl) return orderAmount;

    final installment = currentBnplInstallment;
    if (installment?.totalDueAmount != null) {
      return installment!.totalDueAmount!;
    }

    if (selectedSplit?.installmentAmount != null) {
      return selectedSplit!.installmentAmount!;
    }

    if (selectedSplit?.upfrontAmount != null) {
      return (selectedSplit!.upfrontAmount as num).toDouble();
    }

    return orderAmount;
  }

  double get deliveryCharge =>
      initialDeliveryCharge < 0 ? 0.0 : initialDeliveryCharge;

  double get baseSummaryTotal => isBnpl
      ? bnplPayableAmount + deliveryCharge
      : discountedOrderAmount + deliveryCharge;

  double get gatewayCharge {
    if (isBnpl || isWalletSelected) return 0.0;

    final method = selectedGatewayMethod;
    if (method == null) return 0.0;

    final charge = method.charge ?? 0.0;
    final chargeType = method.chargeType?.trim().toLowerCase();

    if (chargeType == 'percentage') {
      return (charge / 100) * baseSummaryTotal;
    }

    return charge;
  }

  double get summaryTotal => baseSummaryTotal + gatewayCharge;

  String get summaryTotalText => moneyText(summaryTotal);
  String get orderAmountText => moneyText(orderAmount);
  String get couponDiscountText => moneyText(couponDiscount);
  String get discountedOrderAmountText => moneyText(discountedOrderAmount);
  String get bnplFeeText => moneyText(bnplFee);
  String get deliveryChargeText => moneyText(deliveryCharge);
  String get bnplPayableAmountText => moneyText(bnplPayableAmount);
  String get gatewayChargeText => moneyText(gatewayCharge);

  Installment? get currentBnplInstallment {
    final installments = selectedSplit?.installments ?? [];
    if (installments.isEmpty) return null;

    for (final installment in installments) {
      if (installment.isUpfront == true) {
        return installment;
      }
    }

    return installments.first;
  }

  dynamic get _firstCheckoutItem {
    if (sourceArguments['checkout_items'] is List &&
        (sourceArguments['checkout_items'] as List).isNotEmpty) {
      return (sourceArguments['checkout_items'] as List).first;
    }
    return null;
  }

  String moneyText(double? amount) {
    if (amount == null) {
      return '\$0.00';
    }

    return '\$${amount.toPriceText()}';
  }
}
