import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/constants/app_colors.dart';
import '../model/payment_step.dart';

class PaymentStepTile extends StatelessWidget {
  final PaymentStep step;
  final bool isLast;

  const PaymentStepTile({super.key, required this.step, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return Row(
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
                  color: step.completed
                      ? AppColors.primary
                      : AppColors.textfieldHintColor,
                ),
                shape: BoxShape.circle,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: step.completed ? AppColors.primary : AppColors.white,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            if (!isLast)
              Container(
                height: 40.h,
                width: 1.w,
                color: step.completed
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
                      step.title,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13.sp,
                      ),
                    ),
                    Text(
                      step.date,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.arrowColor,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  step.amount,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14.sp,
                    color: AppColors.black,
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
