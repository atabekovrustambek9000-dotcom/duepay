import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';
import 'package:xanzu/common/widgets/extension/string_extension.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../controller/cart_controller.dart';

class CartBottomSection extends GetView<CartController> {
  const CartBottomSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: EdgeInsets.all(8.w),
        margin: EdgeInsets.all(18.w),
        decoration: BoxDecoration(
          color: AppColors.textPrimary,
          borderRadius: BorderRadius.all(Radius.circular(18.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DottedBorder(
              options: RoundedRectDottedBorderOptions(
                radius: Radius.circular(14.r),
                color: AppColors.warning,
                strokeWidth: 1.w,
                dashPattern: const [6, 6],
              ),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(13.r),
                decoration: BoxDecoration(
                  color: Color(0xFFFFAA00).withValues(alpha: 0.09),
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: AppColors.warning,
                      size: 24.w,
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Text(
                        controller.settingsController.splitMessage.value,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    SizedBox(width: 50.w),
                    InkWell(
                      onTap: controller.proceedToSplitPayment,
                      child: Container(
                        padding: EdgeInsets.all(8.r),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Icon(Icons.arrow_forward, size: 22.w),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 18.h),

            /// Total & button
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 52.h,
                    padding: EdgeInsets.symmetric(
                      horizontal: 11.w,
                      vertical: 7.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    child: Obx(
                      () => Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'setting.totalAmount'.trns(),
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            '\$${controller.selectedAmount.toPriceText()}',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: AppButton(
                    text: "setting.fullPayment".trns(),
                    onPressed: controller.proceedToFullPayment,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
