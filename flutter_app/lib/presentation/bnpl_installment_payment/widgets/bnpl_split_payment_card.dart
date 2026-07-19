import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/extension/string_extension.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../../my_order/model/all_order_response_model.dart';
import '../controller/bnpl_payment_controller.dart';

class BnplSplitPaymentCard extends GetView<BnplPaymentController> {
  const BnplSplitPaymentCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final installments = controller.installments;
      if (installments.isEmpty) {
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
                            controller.bnplTitle,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14.sp,
                            ),
                          ),
                          if (controller.bnplSubtitle.isNotEmpty)
                            Text(
                              controller.bnplSubtitle,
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
                  padding: EdgeInsets.symmetric(vertical: 18.h),
                  child: Divider(height: 1.h, color: AppColors.disableColor),
                ),
                Column(
                  children: installments.asMap().entries.map((entry) {
                    final installment = entry.value;
                    return _InstallmentTile(
                      installment: installment,
                      isLast: entry.key == installments.length - 1,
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

class _InstallmentTile extends GetView<BnplPaymentController> {
  const _InstallmentTile({required this.installment, required this.isLast});

  final Installment installment;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final installmentNo = installment.installmentNo ?? 0;
    final isPaid = controller.isPaidInstallment(installment.status);
    final isProcessing = controller.isProcessingInstallment(installment.status);
    final isSelected = controller.selectedInstallmentId.value == installment.id;

    return Opacity(
      opacity: isPaid ? 0.65 : 1,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 18.w,
                height: 18.h,
                padding: EdgeInsets.all(3.r),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: isPaid || isSelected || isProcessing
                        ? AppColors.primary
                        : AppColors.textfieldHintColor,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: isPaid || isSelected || isProcessing
                        ? AppColors.primary
                        : AppColors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              if (!isLast)
                Container(
                  height: 40.h,
                  width: 2.w,
                  color: isPaid || isSelected || isProcessing
                      ? AppColors.primary
                      : AppColors.textfieldHintColor,
                ),
            ],
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: 16.h),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$installmentNo${_suffix(installmentNo)} ${'paymentOptions.payments'.trns()}',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13.sp,
                        ),
                      ),
                      Text(
                        isPaid
                            ? installment.paidAt ?? '--'
                            : installment.dueAt ?? '--',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.arrowColor,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '\$${(installment.totalDueAmount ?? 0).toPriceText()}',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14.sp,
                          color: AppColors.black,
                        ),
                      ),
                      if (isPaid)
                        Text(
                          'paymentOptions.paid'.trns(),
                          style: TextStyle(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.selected,
                          ),
                        )
                      else if (isProcessing)
                        Text(
                          'paymentOptions.processing'.trns(),
                          style: TextStyle(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.orange,
                          ),
                        )
                      else if (isSelected)
                        Text(
                          'paymentOptions.selected'.trns(),
                          style: TextStyle(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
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
}
