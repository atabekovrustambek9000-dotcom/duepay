import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/presentation/payment_option/widgets/deduction_from_wallet_warning_section.dart';

import '../../../common/widgets/common_button/app_button.dart';
import '../controller/payment_option_controller.dart';
import 'coupon_section.dart';
import 'gateway_selector.dart';
import 'payment_method_tile.dart';
import 'split_payment_card.dart';

class PaymentOptionSection extends GetView<PaymentOptionsController> {
  const PaymentOptionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        children: [
          const CouponSection(),
          if (controller.shouldShowSplitPaymentCard) const SplitPaymentCard(),
          if (controller.shouldShowDeductionWarning)
            const DeductionFromWalletWarningSection(),
          if (controller.shouldShowPaymentMethodAndGateway) ...[
            const PaymentMethodTile(),
            const GatewaySelector(),
          ],
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.0.w, vertical: 30.0.h),
            child: AppButton(
              text: "paymentOptions.pay".trns(),
              onPressed: controller.goToOrderSummary,
            ),
          ),
        ],
      ),
    );
  }
}
