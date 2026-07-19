import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../utils/constants/app_colors.dart';
import '../controller/my_order_controller.dart';

class OrderTabBar extends GetView<MyOrderController> {
  const OrderTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52.h,
      margin: EdgeInsets.symmetric(horizontal: 18.w),
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: controller.orderStatusItems.length,
        separatorBuilder: (_, _) => SizedBox(width: 10.w),
        itemBuilder: (BuildContext context, int index) {
          return GestureDetector(
            onTap: () => controller.selectTab(index),
            child: Obx(
              () => Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                decoration: BoxDecoration(
                  color: controller.selectedTab.value == index
                      ? AppColors.primary
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                alignment: Alignment.center,
                child: Text(
                  controller.orderStatusItems[index].label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.sp,

                    fontWeight: FontWeight.w500,
                    color: controller.selectedTab.value == index
                        ? AppColors.textPrimary
                        : AppColors.profileTextColor,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
