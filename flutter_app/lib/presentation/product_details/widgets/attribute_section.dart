import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../controller/product_details_controller.dart';
import '../model/product_details_response_model.dart';

class AttributeSection extends GetView<ProductDetailsController> {
  const AttributeSection({
    super.key,
    required this.title,
    required this.options,
  });

  final String title;
  final List<ProductAttributeOption> options;

  @override
  Widget build(BuildContext context) {
    if (options.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$title:',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15.sp),
          ),
          SizedBox(height: 14.h),
          Obx(() {
            final selected = controller.selectedAttributes[title] ?? '';
            return Wrap(
              spacing: 12.w,
              runSpacing: 12.h,
              children: options.map((option) {
                final label = option.name ?? '';
                final isSelected = selected == label;
                final isOutOfStock = (option.qty ?? 0) <= 0;

                return GestureDetector(
                  onTap: () => controller.selectAttribute(title, label),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 10.h,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.chipBgColor
                          : isOutOfStock
                          ? AppColors.disableColor.withValues(alpha: 0.18)
                          : AppColors.transparent,
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : isOutOfStock
                            ? AppColors.disableColor.withValues(alpha: 0.6)
                            : AppColors.disableColor,
                      ),
                    ),
                    child: Text(
                      isOutOfStock
                          ? '$label (${"productDetails.outOfStock".trns()})'
                          : label,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w500,
                        color: isOutOfStock
                            ? AppColors.textSecondary
                            : AppColors.textPrimary,
                      ),
                    ),
                  ),
                );
              }).toList(),
            );
          }),
        ],
      ),
    );
  }
}
