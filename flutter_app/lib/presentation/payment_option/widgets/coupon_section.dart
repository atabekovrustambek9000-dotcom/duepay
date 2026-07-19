import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/auth_text_field/auth_text_field.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../../../common/widgets/common_button/app_button.dart';
import '../controller/payment_option_controller.dart';

class CouponSection extends GetView<PaymentOptionsController> {
  const CouponSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(18.w),
      child: Row(
        children: [
          Expanded(
            child: AuthTextField(
              label: 'paymentOptions.coupon'.trns(),
              labelFontSize: 14.sp,
              isRequired: false,
              hintText: 'paymentOptions.enterCoupon'.trns(),
              controller: controller.couponController,
              onChanged: controller.onCouponChanged,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 30.0.h, left: 12.0.w),
            child: Obx(
              () => AppButton(
                text: 'paymentOptions.apply'.trns(),
                onPressed: controller.canApplyCoupon.value
                    ? controller.applyCoupon
                    : () {},
                width: 66.w,
                isLoading: controller.isApplyingCoupon.value,
                backgroundColor: controller.canApplyCoupon.value
                    ? AppColors.primary
                    : AppColors.disableColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
