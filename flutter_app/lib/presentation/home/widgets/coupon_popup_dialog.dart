import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:xanzu/presentation/home/model/home_response_model.dart';
import 'package:xanzu/utils/constants/image_string.dart';

import '../../../common/widgets/common_button/app_button.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../controller/home_controller.dart';

class CouponDialog extends StatelessWidget {
  const CouponDialog({
    super.key,
    required this.coupon,
    required this.controller,
  });

  final Coupon coupon;
  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Image.asset(AppImages.couponBg, height: 330.h),
          Positioned(
            top: 15.h,
            left: 0,
            right: 0,
            child: Column(
              children: [
                SvgPicture.asset(AppImages.giftIcon),
                SizedBox(height: 17.h),
                Text(
                  "${"home.get".trns()} ${coupon.discountValue}% ${"home.off".trns()}",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 140.h,
            left: 5,
            right: 5,
            child: Container(
              padding: EdgeInsets.all(20.h),
              decoration: BoxDecoration(
                color: AppColors.textPrimary.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(20.r),
              ),
            ),
          ),
          Positioned(
            bottom: 7,
            left: 5,
            right: 5,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 20.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DottedBorder(
                    options: RoundedRectDottedBorderOptions(
                      radius: Radius.circular(9.r),
                      color: AppColors.primary,
                      dashPattern: const [6, 6],
                    ),
                    child: Container(
                      padding: EdgeInsets.all(12.r),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.chipBgColor,
                        borderRadius: BorderRadius.circular(9.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(AppImages.couponIcon),
                          const SizedBox(width: 10),
                          Text(
                            coupon.code ?? "",
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 15.h),
                  Text(
                    "${"home.valid".trns()} ${coupon.expiresAt}",
                    style: TextStyle(
                      color: AppColors.arrowColor,
                      fontSize: 13.sp,
                    ),
                  ),
                  SizedBox(height: 25.h),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          onPressed: () => Navigator.pop(context),
                          text: "home.close".trns(),
                          height: 35.h,
                          backgroundColor: AppColors.black,
                          borderRadius: 10.r,
                          textStyle: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: AppButton(
                          onPressed: () =>
                              controller.copyToClipboard(coupon.code ?? ""),
                          text: "home.copy&shop".trns(),
                          height: 35.h,
                          borderRadius: 10.r,
                          textStyle: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
