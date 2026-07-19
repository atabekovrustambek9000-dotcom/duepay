import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../utils/constants/app_colors.dart';
import '../controller/order_details_controller.dart';

class OrderTrackingSteps extends GetView<OrderDetailsController> {
  const OrderTrackingSteps({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final status = controller.orderStatus;
      final isWaiting = status == 'waiting_for_delivery';
      final isDelivered = status == 'delivered' || status == 'completed';

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildStartPoint(),
              SizedBox(width: 6.w),
              if (isDelivered) ...[
                Expanded(
                  child: Container(
                    height: 3.h,
                    decoration: BoxDecoration(
                      color: AppColors.success,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                  ),
                ),
              ] else ...[
                Expanded(
                  child: Container(
                    height: 3.h,
                    decoration: BoxDecoration(
                      color: AppColors.success,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Icon(
                  Icons.local_shipping_rounded,
                  size: 22.sp,
                  color: AppColors.fieldBorderColor,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: _DashedLine(
                    color: isWaiting
                        ? AppColors.fieldBorderColor
                        : AppColors.success,
                  ),
                ),
              ],
              SizedBox(width: 6.w),
              Icon(
                Icons.location_on,
                size: 22.sp,
                color: isDelivered
                    ? AppColors.success
                    : AppColors.fieldBorderColor,
              ),
            ],
          ),
          SizedBox(height: 14.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  controller.pickupAddress,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              SizedBox(width: 22.w),
              Expanded(
                child: Text(
                  controller.deliveryAddress,
                  textAlign: TextAlign.end,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    });
  }

  Widget _buildStartPoint() {
    return Container(
      height: 20.h,
      width: 20.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.textPrimary, width: 1.6.w),
      ),
      child: Center(
        child: Container(
          height: 10.h,
          width: 10.w,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.success,
          ),
        ),
      ),
    );
  }
}

class _DashedLine extends StatelessWidget {
  final Color color;

  const _DashedLine({required this.color});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final dashCount = (constraints.maxWidth / 8.w).floor();

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(dashCount, (_) {
            return Container(
              width: 4.w,
              height: 3.h,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(20.r),
              ),
            );
          }),
        );
      },
    );
  }
}
