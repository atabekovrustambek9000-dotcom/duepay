import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../utils/constants/app_colors.dart';
import '../controller/payment_option_controller.dart';
import 'payment_step_title.dart';

class SplitPaymentCard extends GetView<PaymentOptionsController> {
  const SplitPaymentCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final steps = controller.paymentSteps;
      if (controller.selectedSplit.value == null) {
        return const SizedBox.shrink();
      }

      return Padding(
        padding: EdgeInsets.all(18.r),
        child: Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(18.r),
          ),
          child: Column(
            children: [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: controller.toggleExpand,
                child: Row(
                  children: [
                    Icon(
                      Icons.account_balance_wallet,
                      color: AppColors.primary,
                      size: 25.w,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            controller.splitTitle,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14.sp,
                            ),
                          ),
                          if (controller.splitSubtitle.isNotEmpty)
                            Text(
                              controller.splitSubtitle,
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.arrowColor,
                              ),
                            ),
                        ],
                      ),
                    ),
                    Icon(
                      controller.isExpanded.value
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                    ),
                  ],
                ),
              ),
              if (controller.isExpanded.value) ...[
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 18.0.h),
                  child: Divider(
                    height: 1.h,
                    color: AppColors.disableColor,
                  ),
                ),
                Column(
                  children: steps.asMap().entries.map((entry) {
                    return PaymentStepTile(
                      step: entry.value,
                      isLast: entry.key == steps.length - 1,
                    );
                  }).toList(),
                ),
              ],
            ],
          ),
        ),
      );
    });
  }
}
