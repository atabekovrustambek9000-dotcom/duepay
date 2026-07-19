import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common/widgets/auth_text_field/auth_text_field.dart';
import '../../../common/widgets/common_button/app_button.dart';
import '../../../common/widgets/extension/string_extension.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../common/widgets/selector_field/selector_field.dart';
import '../../../utils/constants/app_colors.dart';
import '../controller/all_transaction_controller.dart';
import '../model/all_transaction_type.dart';
import 'status_chip.dart';

class FilterBottomSheet extends GetView<AllTransactionController> {
  const FilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.only(
          left: 18.w,
          right: 18.w,
          top: 12.h,
          bottom: 20.h,
        ),
        decoration: BoxDecoration(
          color: AppColors.background,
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
            Text(
              "allTransaction.filter".trns(),
              style: Get.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.h),

            // Query Field
            AuthTextField(
              label: 'allTransaction.search'.trns(),
              hintText: 'allTransaction.name'.trns(),
              controller: controller.queryController,
              icon: Icons.search,
              isRequired: false,
            ),
            SizedBox(height: 20.h),
            AuthTextField(
              label: 'allTransaction.date'.trns(),
              hintText: "allTransaction.dateHint".trns(),
              controller: controller.dateRangeController,
              icon: Icons.calendar_today,
              readOnly: true,
              onTap: () => controller.selectDateRange(context),
              isRequired: false,
            ),
            SizedBox(height: 20.h),
            CommonSelectorField<TransactionType>(
              hintText: "allTransaction.types".trns(),
              bottomSheetTitle: "allTransaction.trxType".trns(),
              showLevel: true,
              label: "allTransaction.types".trns(),
              isRequired: false,
              emptyText: "empty.trxTypeEmpty".trns(),
              items: controller.transactionsType,
              selectedItem: controller.selectedType,
              onItemSelected: controller.selectTransactionType,
              isLoading: controller.isFirstLoad,
              itemLabelBuilder: (item) =>
                  item.name?.toReadableText().toString() ?? '',
              itemIdBuilder: (item) => item.name.toString(),
            ),
            SizedBox(height: 20.h),
            Text(
              "allTransaction.status".trns(),
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 12.sp,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 10.h),
            Obx(() {
              return Wrap(
                spacing: 16.w,
                runSpacing: 16.h,
                children: controller.transactionStatusList.map((status) {
                  final isSelected =
                      controller.selectedStatus.value == status.key;

                  return StatusChip(
                    item: status,
                    isSelected: isSelected,
                    onTap: () {
                      controller.selectedStatus.value = isSelected
                          ? null
                          : status.key;
                    },
                  );
                }).toList(),
              );
            }),
            SizedBox(height: 40.h),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    onPressed: () => controller.resetFilters(),
                    text: 'allTransaction.resets'.trns(),
                    backgroundColor: AppColors.black,
                    textStyle: TextStyle(
                      color: AppColors.white,
                      fontSize: 16.sp,
                      letterSpacing: 0,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                SizedBox(width: 15.w),
                Expanded(
                  child: AppButton(
                    onPressed: () => controller.applyFilters(),
                    text: 'home.search'.trns(),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
          ],
        ),
      ),
    );
  }
}
