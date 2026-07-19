import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/constants/app_colors.dart';
import '../controller/order_details_controller.dart';
import 'animated_dot_step.dart';

class VerticalStepItem extends StatelessWidget {
  final OrderStep step;
  final bool isLast;

  const VerticalStepItem({super.key, required this.step, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// LEFT INDICATOR
        Column(
          children: [
            AnimatedStepDot(status: step.status),
            if (!isLast)
              Container(
                width: 2.w,
                height: 55.h,
                color: step.status == OrderStepStatus.completed
                    ? AppColors.primary
                    : AppColors.borderColor,
              ),
          ],
        ),

        SizedBox(width: 12.w),

        /// RIGHT CONTENT
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: 10.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  step.subtitle,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.profileTextColor,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
