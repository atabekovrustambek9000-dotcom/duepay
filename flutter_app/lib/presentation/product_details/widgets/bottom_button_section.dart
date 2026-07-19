import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../../../common/widgets/webview_screen/webview_screen.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/snackbar/snackbar_helper.dart';
import '../controller/product_details_controller.dart';

class FixedBottomActionBar extends StatelessWidget {
  const FixedBottomActionBar({super.key, required this.controller});

  final ProductDetailsController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isOutOfStock = controller.isOutOfStock;
      final redirectUrl = controller.redirectUrl;

      return Container(
        margin: EdgeInsets.only(
          bottom: 25.h,
          left: 18.w,
          right: 18.w,
          top: 10.w,
        ),
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: AppColors.textPrimary,
          borderRadius: BorderRadius.circular(18.r),
        ),
        child: Column(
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
                  color: AppColors.warning.withValues(alpha: 0.09),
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
                        redirectUrl == null
                            ? controller.settingsController.splitMessage.value
                            : 'productDetails.buyFromStore'.trns(),
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    if (redirectUrl == null) SizedBox(width: 50.w),
                    if (redirectUrl == null)
                      InkWell(
                        onTap: isOutOfStock
                            ? null
                            : controller.gotoSplitPayment,
                        child: Container(
                          padding: EdgeInsets.all(7.r),
                          decoration: BoxDecoration(
                            color: isOutOfStock
                                ? AppColors.disableColor
                                : AppColors.primary,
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
            redirectUrl == null
                ? Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          text: isOutOfStock
                              ? "productDetails.outOfStock".trns()
                              : "productDetails.addToCart".trns(),
                          onPressed: isOutOfStock
                              ? () {}
                              : controller.addToCart,
                          backgroundColor: isOutOfStock
                              ? AppColors.disableColor
                              : AppColors.white,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: AppButton(
                          text: isOutOfStock
                              ? "productDetails.unavailable".trns()
                              : "productDetails.fullPayment".trns(),
                          onPressed: isOutOfStock
                              ? () {}
                              : controller.gotoFullPayment,
                          backgroundColor: isOutOfStock
                              ? AppColors.disableColor
                              : AppColors.primary,
                        ),
                      ),
                    ],
                  )
                : AppButton(
                    text: 'productDetails.buyNow'.trns(),
                    onPressed: () {
                      if (!controller.homeController.isPurchaseKycActive) {
                        ToastService.showError(
                          'kycVerification.withoutKyc'.trns(),
                        );
                        return;
                      }
                      Get.to(
                        () => WebViewScreen(
                          paymentUrl: redirectUrl,
                          title: controller.product.value?.productName ?? '',
                        ),
                      );
                    },
                  ),
          ],
        ),
      );
    });
  }
}
