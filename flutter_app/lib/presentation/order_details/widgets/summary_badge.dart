import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/constants/app_colors.dart';

class StatusBadge extends StatelessWidget {
  final String status;
  final String label;

  const StatusBadge({super.key, required this.status, required this.label});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color iconColor;
    IconData icon;

    switch (status) {
      case 'payment_success':
        bgColor = AppColors.chipBgColor;
        iconColor = AppColors.primary;
        icon = Icons.check_circle_rounded;
        break;
      case 'waiting_for_delivery':
        bgColor = AppColors.skyBlue.withValues(alpha: 0.1);
        iconColor = AppColors.skyBlue;
        icon = Icons.local_shipping_rounded;
        break;
      case 'delivered':
      case 'completed':
        bgColor = AppColors.success.withValues(alpha: 0.15);
        iconColor = AppColors.green;
        icon = Icons.verified_rounded;
        break;
      case 'cancelled':
      case 'failed':
        bgColor = AppColors.error.withValues(alpha: 0.1);
        iconColor = AppColors.error;
        icon = Icons.cancel_rounded;
        break;
      case 'refunded':
        bgColor = AppColors.warning.withValues(alpha: 0.1);
        iconColor = AppColors.warning;
        icon = Icons.replay_rounded;
        break;
      case 'pending':
      default:
        bgColor = AppColors.pending.withValues(alpha: 0.1);
        iconColor = AppColors.pending;
        icon = Icons.pending_actions_rounded;
        break;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14.sp, color: iconColor),
          SizedBox(width: 5.w),
          Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: iconColor,
            ),
          ),
        ],
      ),
    );
  }
}
