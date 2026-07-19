import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common/widgets/auth_text_field/auth_text_field.dart';
import '../../../common/widgets/common_button/app_button.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../controller/my_order_controller.dart';

class OrderFilterBottomSheet extends StatelessWidget {
  final MyOrderController controller;

  const OrderFilterBottomSheet({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          padding: EdgeInsets.only(
            left: 18.w,
            right: 18.w,
            top: 12.h,
            bottom: 20.h,
          ),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24.r),
              topRight: Radius.circular(24.r),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.center,
                child: Container(
                  height: 4.h,
                  width: 40.w,
                  decoration: BoxDecoration(
                    color: AppColors.grey.withAlpha(130),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              AuthTextField(
                label: 'setting.orderId'.trns(),
                hintText: 'signUp.name'.trns(),
                controller: controller.orderIdController,
                isRequired: false,
              ),
              SizedBox(height: 20.h),
              Text(
                'allTransaction.status'.trns(),
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 12.sp,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 10.h),
              Obx(
                () => Wrap(
                  spacing: 16.w,
                  runSpacing: 16.h,
                  children: controller.orderStatusItems.map((status) {
                    final isSelected =
                        controller.selectedStatus.value == (status.value ?? '');
                    return _OrderStatusChip(
                      label: status.label,
                      isSelected: isSelected,
                      onTap: () {
                        controller.toggleFilterStatus(status.value);
                      },
                    );
                  }).toList(),
                ),
              ),
              SizedBox(height: 30.h),
              AppButton(
                text: 'home.search'.trns(),
                onPressed: controller.applyFilters,
                backgroundColor: AppColors.primary,
              ),
              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderStatusChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _OrderStatusChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: Get.width / 2 - 30.w,
        height: 36.h,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.success : AppColors.textfieldColor,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: isSelected ? AppColors.success : AppColors.transparent,
          ),
        ),
        child: Center(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected
                  ? AppColors.textPrimary
                  : AppColors.profileTextColor,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
