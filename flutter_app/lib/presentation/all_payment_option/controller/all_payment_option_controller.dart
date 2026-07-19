import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../backend/secure_api_controller.dart';
import '../model/split_response_model.dart';

class AllPaymentOptionController extends GetxController {
  final SecureApiController secureApiController;

  AllPaymentOptionController({required this.secureApiController});

  final selectedPaymentMethod = 0.obs;
  final RxBool isLoading = false.obs;
  final RxList<Split> splits = <Split>[].obs;
  final RxString currencySymbol = ''.obs;
  final RxInt maxSplit = 0.obs;
  final RxDouble amount = 0.0.obs;
  final RxnString appliedCouponCode = RxnString();
  final Rxn<Split> selectedSplit = Rxn<Split>();
  final sourceArguments = <String, dynamic>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _readArguments();
    loadSplit();
  }

  void _readArguments() {
    final args = Get.arguments;
    if (args is Map) {
      sourceArguments.assignAll(Map<String, dynamic>.from(args));
      if (args['amount'] != null) {
        amount.value = _parseAmount(args['amount']);
      }
      final couponCode = args['coupon_code']?.toString().trim();
      if (couponCode != null && couponCode.isNotEmpty) {
        appliedCouponCode.value = couponCode;
      }
    }
  }

  Future<void> loadSplit({
    double? overrideAmount,
    String? couponCode,
  }) async {
    final double requestAmount = overrideAmount ?? amount.value;
    final String? requestCouponCode = _resolveCouponCode(couponCode);

    // Keep the previous split id so we can restore the closest matching
    // selection after the API returns updated installment plans.
    final previousSelectedSplitId = selectedSplit.value?.id;

    await secureApiController.ensureInitialized();
    isLoading.value = true;
    try {
      final response = await secureApiController.api!.getSplit(
        amount: requestAmount,
        couponCode: requestCouponCode,
      );
      if (response.status == true) {
        final data = response.data;
        amount.value = requestAmount;
        appliedCouponCode.value = requestCouponCode;
        sourceArguments['amount'] = requestAmount.toStringAsFixed(2);
        if (requestCouponCode == null) {
          sourceArguments.remove('coupon_code');
        } else {
          sourceArguments['coupon_code'] = requestCouponCode;
        }

        splits.assignAll(data?.splits ?? []);
        currencySymbol.value = data?.currencySymbol ?? '';
        maxSplit.value = data?.maxSplit ?? 0;

        if (splits.isEmpty) {
          selectedPaymentMethod.value = 0;
          selectedSplit.value = null;
          return;
        }

        final matchedIndex = previousSelectedSplitId == null
            ? -1
            : splits.indexWhere((split) => split.id == previousSelectedSplitId);

        if (matchedIndex >= 0) {
          selectedPaymentMethod.value = matchedIndex;
        } else if (selectedPaymentMethod.value >= splits.length) {
          selectedPaymentMethod.value = 0;
        }

        selectedSplit.value = splits[selectedPaymentMethod.value];
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      isLoading.value = false;
    }
  }

  String? _resolveCouponCode(String? couponCode) {
    if (couponCode != null) {
      final normalizedCoupon = couponCode.trim();
      return normalizedCoupon.isEmpty ? null : normalizedCoupon;
    }

    final existingCoupon = appliedCouponCode.value?.trim();
    if (existingCoupon == null || existingCoupon.isEmpty) {
      return null;
    }

    return existingCoupon;
  }

  double _parseAmount(dynamic value) {
    if (value == null) return 0.0;
    final raw = value.toString().trim();
    if (raw.isEmpty) return 0.0;
    final cleaned = raw.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(cleaned) ?? 0.0;
  }
}
