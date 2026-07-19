import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/presentation/payment_option/controller/payment_option_controller.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import 'step_tab.dart';

class PaymentStepTabBar extends GetView<PaymentOptionsController> {
  const PaymentStepTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.0.w),
        child: DottedBorder(
          options: RoundedRectDottedBorderOptions(
            radius: Radius.circular(16.r),
            color: AppColors.textfieldHintColor,
            strokeWidth: 1.w,
            dashPattern: const [4, 6],
          ),
          child: Container(
            padding: EdgeInsets.all(8.r),

            child: Row(
              children: [
                StepTab(
                  title: 'paymentOptions.shippingAddress'.trns(),
                  isActive: controller.selectedStep.value == 0,
                  onTap: controller.goToShipping,
                ),
                StepTab(
                  title: 'paymentOptions.payment'.trns(),
                  isActive: controller.selectedStep.value == 1,
                  onTap: controller.goToPayment,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
