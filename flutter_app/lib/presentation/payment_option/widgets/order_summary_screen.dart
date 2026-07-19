import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../../../common/widgets/info_tile/info_tile.dart';
import '../controller/payment_option_controller.dart';

class OrderSummaryScreen extends GetView<PaymentOptionsController> {
  const OrderSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Column(
        children: [
          CommonHeader(title: 'paymentOptions.orderSummary'.trns()),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    margin: EdgeInsets.all(18.w),
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(color: AppColors.borderColor),
                    ),
                    child: Container(
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(color: AppColors.borderColor),
                      ),
                      child: Column(
                        children: [
                          InfoTile(
                            label: 'paymentOptions.date'.trns(),
                            value: controller.summaryDate,
                          ),
                          InfoTile(
                            label: 'paymentOptions.name'.trns(),
                            value: controller.summaryProductName,
                          ),
                          InfoTile(
                            label: 'paymentOptions.quantity'.trns(),
                            value: controller.summaryQuantity,
                          ),
                          if (controller.isBnpl.value)
                            InfoTile(
                              label: 'paymentOptions.bnplPayment'.trns(),
                              value: controller.summaryBnplPaymentLabel,
                            ),
                          if (controller.isBnpl.value)
                            InfoTile(
                              label: 'paymentOptions.paymentDate'.trns(),
                              value: controller.summaryBnplPaymentDate,
                            )
                          else
                            InfoTile(
                              label: 'paymentOptions.paymentMethod'.trns(),
                              value: controller.summaryPaymentMethod,
                            ),
                          InfoTile(
                            label: 'paymentOptions.number'.trns(),
                            value: controller.summaryNumber,
                          ),
                          InfoTile(
                            label: 'paymentOptions.address'.trns(),
                            value: controller.summaryAddress,
                          ),
                          InfoTile(
                            label: 'paymentOptions.productPrice'.trns(),
                            value: controller.orderAmountText,
                          ),
                          if (controller.shouldShowCouponDiscount)
                            InfoTile(
                              label: 'paymentOptions.couponDiscount'.trns(),
                              value: '-${controller.couponDiscountText}',
                            ),
                          if (controller.isBnpl.value)
                            InfoTile(
                              label: 'paymentOptions.bnplFee'.trns(),
                              value: controller.bnplFeeText,
                            ),
                          if (controller.isBnpl.value)
                            InfoTile(
                              label: 'paymentOptions.payableNow'.trns(),
                              value: controller.bnplPayableAmountText,
                            ),
                          if (!controller.isBnpl.value)
                            InfoTile(
                              label: 'paymentOptions.deliveryCharge'.trns(),
                              value: controller.deliveryChargeText,
                            ),
                          if (controller.shouldShowGatewayCharge)
                            InfoTile(
                              label: 'paymentOptions.gatewayCharge'.trns(),
                              value: controller.gatewayChargeText,
                            ),
                          InfoTile(
                            label: controller.isBnpl.value
                                ? 'paymentOptions.totalIncludeCharge'.trns()
                                : 'paymentOptions.total'.trns(),
                            value: controller.summaryTotalText,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 18.w,
                      vertical: 30.h,
                    ),
                    child: Obx(
                      () => AppButton(
                        text: 'paymentOptions.pay'.trns(),
                        isLoading: controller.isSubmittingOrder.value,
                        onPressed: controller.submitOrder,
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
