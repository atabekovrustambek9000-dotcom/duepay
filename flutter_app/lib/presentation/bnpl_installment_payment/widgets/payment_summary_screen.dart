import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/common/widgets/info_tile/info_tile.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../controller/bnpl_payment_controller.dart';

class BnplPaymentSummaryScreen extends GetView<BnplPaymentController> {
  const BnplPaymentSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Column(
        children: [
          CommonHeader(title: 'paymentOptions.paymentSummary'.trns()),
          Expanded(
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.all(18.w),
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(14.r),
                    border: Border.all(color: AppColors.borderColor),
                  ),
                  child: Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(10.r),
                      border: Border.all(color: AppColors.borderColor),
                    ),
                    child: Obx(
                      () => Column(
                        children: [
                          InfoTile(
                            label: 'paymentOptions.installmentAmount'.trns(),
                            value: controller.installmentAmountText,
                          ),
                          InfoTile(
                            label: 'paymentOptions.gatewayCharge'.trns(),
                            value: controller.gatewayChargeText,
                          ),
                          InfoTile(
                            label: 'paymentOptions.totalPayable'.trns(),
                            value: controller.totalPayableText,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 18.w,
                    vertical: 30.h,
                  ),
                  child: Obx(
                    () => AppButton(
                      text: 'paymentOptions.pay'.trns(),
                      isLoading: controller.isSubmittingOrder.value,
                      onPressed: controller.submitBnplPayment,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
