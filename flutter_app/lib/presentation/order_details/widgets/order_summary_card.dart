import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../controller/order_details_controller.dart';
import 'summary_badge.dart';

class OrderSummaryCard extends StatelessWidget {
  final OrderDetailsController controller;

  const OrderSummaryCard({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final summary = controller.summary;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'order_details.orderSummary'.trns(),
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14.sp,
              color: AppColors.profileTextColor,
            ),
          ),
          SizedBox(height: 12.h),
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Column(
              children: summary.entries
                  .map(
                    (e) => Padding(
                      padding: EdgeInsets.symmetric(vertical: 9.h),
                      child: Row(
                        children: [
                          Text(
                            e.key,
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.profileTextColor,
                            ),
                          ),
                          const Spacer(),
                          e.key == 'Status' ||
                                  e.key == 'order_details.summaryStatus'.trns()
                              ? StatusBadge(
                                  status: controller.orderStatus,
                                  label: e.value,
                                )
                              : Text(
                                  e.value,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13.sp,
                                  ),
                                ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
