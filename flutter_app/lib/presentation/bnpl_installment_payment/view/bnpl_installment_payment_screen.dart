import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/presentation/payment_option/widgets/gateway_selector.dart';
import 'package:xanzu/presentation/payment_option/widgets/payment_method_tile.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../controller/bnpl_payment_controller.dart';
import '../widgets/bnpl_split_payment_card.dart';

class BnplInstallmentPaymentScreen extends GetView<BnplPaymentController> {
  const BnplInstallmentPaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Column(
        children: [
          CommonHeader(title: 'paymentOptions.payment'.trns()),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const BnplSplitPaymentCard(),
                  const PaymentMethodTile(),
                  const GatewaySelector(),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 18.w,
                      vertical: 30.h,
                    ),
                    child: Obx(
                      () => AppButton(
                        text: 'paymentOptions.pay'.trns(),
                        isLoading: controller.isSubmittingOrder.value,
                        onPressed: () {
                          if (!controller.hasPendingInstallment) {
                            return;
                          }
                          controller.goToPaymentSummary();
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
