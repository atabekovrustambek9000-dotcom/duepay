import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../controller/all_payment_option_controller.dart';

class AllPaymentMethodTile extends StatelessWidget {
  const AllPaymentMethodTile({super.key, required this.controller});

  final AllPaymentOptionController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final items = controller.splits;
      if (items.isEmpty) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 30.h),
          child: Text(
            'paymentOptions.noPaymentOptions'.trns(),
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.profileTextColor,
            ),
          ),
        );
      }
      return ListView.separated(
        itemCount: items.length,
        shrinkWrap: true,
        padding: EdgeInsets.all(18.0.r),
        physics: const NeverScrollableScrollPhysics(),
        separatorBuilder: (BuildContext context, int index) {
          return SizedBox(height: 13.h);
        },
        itemBuilder: (BuildContext context, int index) {
          final split = items[index];
          final title = split.headerText ?? split.planText ?? '';
          final subtitle = split.interestText ?? split.subtitle ?? '';
          final amountText = split.amountText?.trim();
          final trailingTitle = amountText;
          final trailingSubtitle = split.planText ?? '';

          return Obx(
            () => ListTile(
              tileColor: AppColors.white,
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  color: controller.selectedPaymentMethod.value == index
                      ? AppColors.fieldBorderColor
                      : AppColors.transparent,
                  width: 1.w,
                ),
                borderRadius: BorderRadius.circular(12.r),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 6.h,
              ),
              onTap: () {
                controller.selectedPaymentMethod.value = index;
                controller.selectedSplit.value = split;
              },
              leading: Container(
                width: 18.w,
                height: 18.h,
                padding: EdgeInsets.all(2.5.r),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: controller.selectedPaymentMethod.value == index
                        ? AppColors.black
                        : AppColors.textfieldHintColor,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: controller.selectedPaymentMethod.value == index
                        ? AppColors.black
                        : AppColors.textfieldHintColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              title: Text(
                title,
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                subtitle,
                style: TextStyle(
                  fontSize: 11.sp,
                  color: AppColors.profileTextColor,
                  fontWeight: FontWeight.w400,
                ),
              ),
              trailing: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    trailingTitle ?? '\$0.0',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    trailingSubtitle,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: AppColors.profileTextColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}
