import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../../utils/constants/app_colors.dart';
import '../controller/product_details_controller.dart';

class ProductInfoSection extends GetView<ProductDetailsController> {
  const ProductInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final product = controller.product.value;
      if (product == null) return const SizedBox.shrink();
      final hasDiscount =
          controller.hasAnyDiscount &&
          controller.totalOriginalPrice > controller.totalFinalPrice;
      final rating = product.reviews?.average;
      final category = product.category?.name ?? '';

      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    product.productName ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                if (hasDiscount)
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 5.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.bottomNavBackground,
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                    child: Text(
                      product.discountText ?? '',
                      style: TextStyle(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.white,
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(height: 15.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  '\$${controller.totalFinalPriceText}',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(width: 8.w),
                if (hasDiscount)
                  Text(
                    '\$${controller.totalOriginalPriceText}',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp,
                      color: AppColors.textSecondary,
                      decoration: TextDecoration.lineThrough,
                      decorationColor: AppColors.textSecondary,
                    ),
                  ),
                const Spacer(),
                Icon(Icons.star, color: AppColors.warning, size: 18.sp),
                SizedBox(width: 4.w),
                Text(
                  rating == null ? '0.0' : rating.toStringAsFixed(1),
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            if (category.isNotEmpty)
              Text.rich(
                TextSpan(
                  text: '${"home.category".trns()} : ',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                  ),
                  children: [
                    TextSpan(
                      text: category,
                      style: TextStyle(
                        color: AppColors.error,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      );
    });
  }
}
