import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/presentation/all_payment_option/controller/all_payment_option_controller.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../../../utils/constants/image_string.dart';

class AllPaymentHeaderSection extends StatelessWidget {
  const AllPaymentHeaderSection({super.key, required this.controller});

  final AllPaymentOptionController controller;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Stack(
          children: [
            Stack(
              children: [
                Container(
                  height: 340.h,
                  decoration: const BoxDecoration(color: AppColors.textPrimary),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Image.asset(
                    AppImages.paymentImage2,
                    height: 305.h,
                    width: 282.w,
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Image.asset(AppImages.paymentBg, fit: BoxFit.fill),
            ),
          ],
        ),
        const CommonHeader(
          color: AppColors.white,
          title: '',
          brightness: Brightness.light,
        ),
        Positioned(
          bottom: 0,
          child: Padding(
            padding: EdgeInsets.all(18.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${"paymentOptions.chooseFlexible".trns()}\n${"paymentOptions.paymentOptions".trns()}',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 30.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 10.h),
                Text(
                  '${"paymentOptions.splitPayment".trns()} ${controller.maxSplit} ${"paymentOptions.easyPayment".trns()}',
                  style: TextStyle(
                    color: AppColors.white.withValues(alpha: 0.8),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
