import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_network_image/common_network_image.dart';
import 'package:xanzu/common/widgets/extension/string_extension.dart';

import '../../../utils/constants/app_colors.dart';
import '../controller/cart_controller.dart';
import '../model/cart_item.dart';
import 'quantity_selector.dart';
import 'swipe_delete_bg.dart';

class CartItemCard extends StatelessWidget {
  final CartItem item;

  const CartItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CartController>();

    return Obx(
      () => Dismissible(
        key: ValueKey(item.id),
        direction: DismissDirection.horizontal,
        background: SwipeDeleteBg(alignLeft: true),
        secondaryBackground: SwipeDeleteBg(alignLeft: false),
        onDismissed: (_) => controller.removeItem(item),
        child: Container(
          padding: EdgeInsets.only(
            left: 5.w,
            right: 12.w,
            top: 12.h,
            bottom: 12.h,
          ),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            children: [
              Transform.scale(
                scale: 1.05,
                child: Checkbox(
                  value: controller.isSelected(item.id),
                  onChanged: (_) => controller.toggleSelection(item.id),
                  activeColor: AppColors.primary,
                  checkColor: AppColors.textPrimary,
                  visualDensity: VisualDensity.compact,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  splashRadius: 0,
                  side: BorderSide(color: AppColors.fieldBorderColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
              ),
              SizedBox(width: 5.w),

              /// Image
              InkWell(
                onTap: () => controller.gotoEditProduct(item),
                borderRadius: BorderRadius.circular(8.r),
                child: Container(
                  height: 55.h,
                  width: 52.h,
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(color: AppColors.borderColor),
                  ),
                  child: CommonNetworkImage(
                    imageUrl: item.image,
                    fit: BoxFit.cover,
                    borderRadius: BorderRadius.circular(5.r),
                    errorBorderRadius: BorderRadius.circular(5.r),
                  ),
                ),
              ),
              SizedBox(width: 11.w),

              /// Title & qty
              Expanded(
                child: InkWell(
                  onTap: () => controller.gotoEditProduct(item),
                  borderRadius: BorderRadius.circular(10.r),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 2.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (item.selectedAttributesText.isNotEmpty) ...[
                          SizedBox(height: 4.h),
                          Text(
                            item.selectedAttributesText,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                        SizedBox(height: 8.h),
                        CartQuantitySelector(item: item),
                      ],
                    ),
                  ),
                ),
              ),

              /// Price
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: () => controller.removeItem(item),
                    child: Icon(
                      Icons.close,
                      color: AppColors.fieldBorderColor,
                      size: 22.sp,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    "\$${((item.price.toDoubleSafe() ?? 0) * item.quantity).toPriceText()}",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
