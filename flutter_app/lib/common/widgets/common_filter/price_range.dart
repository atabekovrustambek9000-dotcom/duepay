import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../../common/controller/search_filter_controller/search_filter_controller.dart';
import '../../../utils/constants/app_colors.dart';

class FilterPriceRange extends StatelessWidget {
  const FilterPriceRange({super.key, required this.controller});

  final SearchFilterController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 20.h, bottom: 12.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'home.priceRange'.trns(),
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '\$${controller.priceRange.value.start.toInt()} - \$${controller.priceRange.value.end.toInt()}',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          RangeSlider(
            values: controller.priceRange.value,
            min: controller.minPriceLimit.value,
            max: controller.maxPriceLimit.value,
            activeColor: AppColors.textPrimary,
            inactiveColor: AppColors.borderColor,
            padding: EdgeInsets.zero,
            onChanged: controller.updatePriceRange,
          ),
        ],
      ),
    );
  }
}
