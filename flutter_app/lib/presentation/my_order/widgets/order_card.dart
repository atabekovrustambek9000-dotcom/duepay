import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/presentation/my_order/model/all_order_response_model.dart';

import '../../../utils/constants/app_colors.dart';
import '../controller/my_order_controller.dart';
import 'order_bottom_section.dart';
import 'order_item_row.dart';
import 'order_top_row.dart';

class OrderCard extends GetView<MyOrderController> {
  const OrderCard({super.key, required this.order, required this.index});

  final Order order;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isExpanded = controller.isExpanded(order.id.toString());
      final visibleItems = isExpanded
          ? order.items
          : order.items?.take(1).toList();

      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => controller.onTapOrderCard(order),
          borderRadius: BorderRadius.circular(16.r),
          child: Container(
            margin: EdgeInsets.only(bottom: 16.h),
            padding: EdgeInsets.all(14.w),
            decoration: BoxDecoration(
              color: AppColors.white,
              border: Border.all(color: AppColors.borderColor),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                OrderTopRow(
                  order: order,
                  isExpanded: isExpanded,
                  onToggle: (order.items?.length ?? 0) > 1
                      ? () =>
                            controller.toggleOrderExpansion(order.id.toString())
                      : null,
                ),
                SizedBox(height: 14.h),
                const Divider(
                  height: 1,
                  thickness: 1,
                  color: AppColors.borderColor,
                ),
                SizedBox(height: 14.h),
                ...List.generate(visibleItems?.length ?? 0, (itemIndex) {
                  final item = visibleItems?[itemIndex];

                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: itemIndex == (visibleItems?.length ?? 0) - 1
                          ? 0
                          : 14.h,
                    ),
                    child: Column(
                      children: [
                        OrderItemRow(item: item),
                        if (itemIndex != (visibleItems?.length ?? 0) - 1) ...[
                          SizedBox(height: 14.h),
                          const Divider(
                            height: 1,
                            thickness: 1,
                            color: AppColors.borderColor,
                          ),
                        ],
                      ],
                    ),
                  );
                }),
                SizedBox(height: 14.h),
                const Divider(
                  height: 1,
                  thickness: 1,
                  color: AppColors.borderColor,
                ),
                SizedBox(height: 14.h),
                OrderBottomSection(order: order, index: index),
              ],
            ),
          ),
        ),
      );
    });
  }
}
