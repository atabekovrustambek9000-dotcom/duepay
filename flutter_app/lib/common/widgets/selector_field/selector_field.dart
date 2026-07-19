import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/helper/spin_loader.dart';
import '../empty_screen/empty_screen.dart';

class CommonSelectorField<T> extends StatelessWidget {
  final String hintText;
  final String label;
  final String bottomSheetTitle;
  final RxList<T> items;
  final Rx<T?> selectedItem;
  final Function(T) onItemSelected;
  final String Function(T) itemLabelBuilder;
  final String Function(T) itemIdBuilder;
  final RxBool isLoading;
  final double? height;
  final String? emptyText;
  final bool showLevel;
  final bool isRequired;

  const CommonSelectorField({
    super.key,
    required this.hintText,
    this.label = '',
    required this.bottomSheetTitle,
    required this.items,
    required this.selectedItem,
    required this.onItemSelected,
    required this.itemLabelBuilder,
    required this.itemIdBuilder,
    required this.isLoading,
    this.height,
    this.emptyText,
    this.showLevel = true,
    this.isRequired = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showLevel) ...[
          Text.rich(
            TextSpan(
              text: "$label ",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 12.sp,
                color: AppColors.textPrimary,
              ),
              children: [
                isRequired && label.isNotEmpty
                    ? const TextSpan(
                        text: "*",
                        style: TextStyle(color: AppColors.error),
                      )
                    : const TextSpan(),
              ],
            ),
          ),
          SizedBox(height: 10.h),
        ],
        GestureDetector(
          onTap: () {
            Get.bottomSheet(
              Obx(() => _buildBottomSheetContent()),
              backgroundColor: AppColors.background,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
              ),
            );
          },
          child: Container(
            padding: EdgeInsets.only(
              left: 16.w,
              right: 16.w,
              top: 15.h,
              bottom: 15.h,
            ),
            decoration: BoxDecoration(
              color: AppColors.textfieldColor,
              borderRadius: BorderRadius.circular(14).w,
            ),
            child: Row(
              children: [
                Obx(
                  () => Text(
                    selectedItem.value != null
                        ? itemLabelBuilder(selectedItem.value as T)
                        : hintText,
                    style: TextStyle(
                      fontSize: selectedItem.value != null ? 15.sp : 14.sp,
                      fontWeight: selectedItem.value != null
                          ? FontWeight.w600
                          : FontWeight.w500,
                      color: selectedItem.value != null
                          ? AppColors.textPrimary
                          : AppColors.textPrimary60,
                    ),
                  ),
                ),
                Spacer(),
                Icon(
                  Icons.keyboard_arrow_down,
                  color: AppColors.textPrimary,
                  size: 23.sp,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomSheetContent() {
    return AnimatedSize(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: height ?? 0.6.sh),
        child: Column(
          children: [
            Center(
              child: Container(
                width: 30.w,
                height: 4.h,
                margin: EdgeInsets.only(top: 9.h),
                decoration: BoxDecoration(
                  color: AppColors.textPrimary.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(18.w, 18.h, 18.w, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    bottomSheetTitle,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Divider(color: AppColors.textPrimary.withValues(alpha: 0.2)),
                ],
              ),
            ),
            Expanded(child: _buildContent()),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    if (isLoading.value) {
      return Center(child: SpinLoader.loader());
    }

    if (items.isEmpty) {
      return Center(child: EmptyScreen.empty(title: emptyText));
    }

    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 8.h),
      itemCount: items.length,
      separatorBuilder: (_, _) => SizedBox(height: 4.h),
      itemBuilder: (context, index) {
        final item = items[index];
        final isSelected =
            selectedItem.value != null &&
            itemIdBuilder(item) == itemIdBuilder(selectedItem.value as T);

        return GestureDetector(
          onTap: () {
            onItemSelected(item);
            Get.back();
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primary.withValues(alpha: 0.07)
                  : null,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    itemLabelBuilder(item),
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w600,
                    ),
                  ),
                ),
                if (isSelected)
                  Icon(
                    Icons.check_circle,
                    color: AppColors.primary,
                    size: 20.sp,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
