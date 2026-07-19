import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../../utils/constants/app_colors.dart';
import '../controller/product_details_controller.dart';

class DetailsTabBar extends GetView<ProductDetailsController> {
  const DetailsTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    final tabs = [
      'productDetails.description'.trns(),
      'productDetails.review'.trns(),
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w),
      child: Row(
        children: List.generate(
          tabs.length,
          (index) => Obx(
            () => Expanded(
              child: GestureDetector(
                onTap: () => controller.selectedTab.value = index,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  margin: EdgeInsets.only(right: index == 2 ? 0 : 8.w),
                  decoration: BoxDecoration(
                    color: controller.selectedTab.value == index
                        ? AppColors.primary
                        : AppColors.background,
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: Center(
                    child: Text(
                      tabs[index],
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 14.sp,
                        color: controller.selectedTab.value == index
                            ? AppColors.textPrimary
                            : AppColors.profileTextColor,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
