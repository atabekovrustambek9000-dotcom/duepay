import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';

import '../../../utils/constants/app_colors.dart';
import '../controller/product_details_controller.dart';

class DescriptionSection extends GetView<ProductDetailsController> {
  const DescriptionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final product = controller.product.value;
      if (product == null) return const SizedBox.shrink();

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product.productName ?? '',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 20.sp,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 10.h),
          HtmlWidget(
            product.description ?? '',
            textStyle: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 14.sp,
              color: AppColors.profileTextColor,
            ),
          ),
        ],
      );
    });
  }
}
