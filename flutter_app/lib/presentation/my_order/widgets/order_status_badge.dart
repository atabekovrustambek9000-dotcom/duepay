import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../../utils/constants/app_colors.dart';

class OrderStatusBadge extends StatelessWidget {
  final String status;

  const OrderStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    late Color iconColor;
    late IconData icon;
    late String label;

    switch (status) {
      case 'payment_success':
        iconColor = AppColors.primary;
        icon = Icons.check_circle_rounded;
        label = 'order_details.statusActive'.trns();
        break;

      case 'pending':
        iconColor = AppColors.pending;
        icon = Icons.pending_actions_rounded;
        label = 'order_details.statusPending'.trns();
        break;

      case 'waiting_for_delivery':
        iconColor = AppColors.skyBlue;
        icon = Icons.local_shipping_outlined;
        label = 'order_details.statusWaiting'.trns();
        break;

      case 'delivered':
        iconColor = AppColors.green;
        icon = Icons.verified_rounded;
        label = 'order_details.statusDelivered'.trns();
        break;

      case 'completed':
        iconColor = AppColors.green;
        icon = Icons.check_circle_rounded;
        label = 'order_details.statusCompleted'.trns();
        break;

      case 'cancelled':
        iconColor = AppColors.error;
        icon = Icons.cancel_rounded;
        label = 'order_details.statusCancelled'.trns();
        break;

      case 'failed':
        iconColor = AppColors.error;
        icon = Icons.cancel_rounded;
        label = 'order_details.statusFailed'.trns();
        break;

      case 'refunded':
        iconColor = AppColors.warning;
        icon = Icons.replay_rounded;
        label = 'order_details.statusRefunded'.trns();
        break;

      default:
        iconColor = AppColors.textPrimary40;
        icon = Icons.receipt_long_outlined;
        label = status;
        break;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14.sp, color: iconColor),
        SizedBox(width: 4.w),
        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
