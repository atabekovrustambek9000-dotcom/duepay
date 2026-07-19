import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/presentation/my_order/model/all_order_response_model.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import 'order_status_badge.dart';

class OrderTopRow extends StatelessWidget {
  final Order order;
  final bool isExpanded;
  final VoidCallback? onToggle;

  const OrderTopRow({
    super.key,
    required this.order,
    required this.isExpanded,
    this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final hiddenItemCount = (order.items?.length ?? 0) > 1
        ? order.items?.length ?? 0 - 1
        : 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                '${'order_details.order'.trns()} #${order.orderNumber}',
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.profileTextColor,
                ),
              ),
            ),
            OrderStatusBadge(status: order.status ?? ''),
          ],
        ),

        if (hiddenItemCount > 0) ...[
          SizedBox(height: 10.h),
          InkWell(
            onTap: onToggle,
            borderRadius: BorderRadius.circular(8.r),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 2.h),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '$hiddenItemCount ${'order_details.moreOrder'.trns()}',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_down_rounded
                        : Icons.keyboard_arrow_right_rounded,
                    size: 22.sp,
                    color: AppColors.textPrimary,
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
