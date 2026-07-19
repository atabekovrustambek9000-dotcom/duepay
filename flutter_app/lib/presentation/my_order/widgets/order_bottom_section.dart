import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/app/routes/routes.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../controller/my_order_controller.dart';
import '../model/all_order_response_model.dart';
import 'icon_cancel_button.dart';

class OrderBottomSection extends GetView<MyOrderController> {
  const OrderBottomSection({
    super.key,
    required this.order,
    required this.index,
  });

  final Order order;
  final int index;

  @override
  Widget build(BuildContext context) {
    if (order.isActiveBnpl == true) {
      return Row(
        children: [
          Expanded(
            child: _statusButton(
              color: AppColors.grey,
              textColor: AppColors.textPrimary,
              text:
                  '${order.paidInstallments}/${order.totalInstallments} ${'setting.payment'.trns()}',
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: AppButton(
              text: 'setting.nextPay'.trns(),
              borderRadius: 10.r,
              onPressed: () {
                Get.toNamed(BaseRoute.bnplPayment, arguments: {'order': order});
              },
              height: 36.h,
            ),
          ),
        ],
      );
    }

    switch (order.status) {
      case 'payment_success':
        return _statusButton(
          text: 'setting.activeOrder'.trns(),
          color: AppColors.primary,
          textColor: AppColors.textPrimary,
        );

      case 'pending':
        return Row(
          children: [
            Expanded(
              child: _statusButton(
                text: 'setting.pendingOrder'.trns(),
                color: AppColors.grey,
                textColor: AppColors.textPrimary,
              ),
            ),
            SizedBox(width: 10.w),
            IconCancelButton(
              onTap: () {
                controller.cancelOrder(order.orderNumber.toString());
              },
            ),
          ],
        );

      case 'waiting_for_delivery':
        return _statusButton(
          text: 'setting.waitingForDelivery'.trns(),
          color: AppColors.grey,
          textColor: AppColors.textPrimary,
        );

      case 'delivered':
        return _statusButton(
          text: 'setting.deliveredOrder'.trns(),
          color: AppColors.grey,
          textColor: AppColors.textPrimary,
        );

      case 'completed':
        return _statusButton(
          text: 'setting.completedOrder'.trns(),
          color: AppColors.grey,
          textColor: AppColors.textPrimary,
        );

      case 'cancelled':
        return AppButton(
          text: 'setting.cancelledOrder'.trns(),
          onPressed: () {},
          height: 36.h,
          textStyle: TextStyle(
            fontSize: 15.sp,
            letterSpacing: 0,
            color: AppColors.error,
            fontWeight: FontWeight.w600,
          ),
          backgroundColor: AppColors.error.withValues(alpha: 0.08),
        );

      case 'failed':
        return AppButton(
          text: 'setting.failedOrder'.trns(),
          onPressed: () {},
          height: 36.h,
          textStyle: TextStyle(
            fontSize: 15.sp,
            letterSpacing: 0,
            color: AppColors.error,
            fontWeight: FontWeight.w600,
          ),
          backgroundColor: AppColors.error.withValues(alpha: 0.08),
        );

      case 'refunded':
        return _statusButton(
          text: 'setting.refundedOrder'.trns(),
          color: AppColors.grey,
          textColor: AppColors.textPrimary,
        );

      default:
        return _statusButton(
          text: order.status ?? '',
          color: AppColors.textPrimary40,
        );
    }
  }

  Widget _statusButton({
    required String text,
    required Color color,
    Color textColor = AppColors.white,
  }) {
    return AppButton(
      text: text,
      onPressed: () {},
      height: 36.h,
      borderRadius: 10.r,
      textStyle: TextStyle(
        fontSize: 15.sp,
        letterSpacing: 0,
        color: textColor,
        fontWeight: FontWeight.w600,
      ),
      backgroundColor: color.withValues(
        alpha: textColor == AppColors.white ? 1 : 0.2,
      ),
    );
  }
}
