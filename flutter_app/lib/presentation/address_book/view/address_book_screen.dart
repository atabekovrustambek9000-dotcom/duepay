import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/common/widgets/empty_screen/empty_screen.dart';
import 'package:xanzu/presentation/address_book/model/address_model.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../controller/address_book_controller.dart';
import '../widgets/add_new_address_screen.dart';
import '../widgets/address_book_shimmer.dart';

class AddressBookScreen extends GetView<AddressController> {
  const AddressBookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Column(
        children: [
          CommonHeader(title: "addressBook.title".trns()),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const AddressBookShimmer();
              }

              if (controller.addresses.isEmpty) {
                return EmptyScreen.empty(title: "empty.addressEmpty".trns());
              }

              return RefreshIndicator(
                onRefresh: controller.loadAddresses,
                child: ListView.builder(
                  padding: EdgeInsets.all(18.w),
                  itemCount: controller.addresses.length,
                  itemBuilder: (_, index) {
                    final item = controller.addresses[index];
                    return _addressCard(item, controller);
                  },
                ),
              );
            }),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.0.w, vertical: 18.0.h),
            child: AppButton(
              text: "addressBook.addAddress".trns(),
              onPressed: () {
                controller.resetForm();
                Get.to(() => AddNewAddressScreen(controller: controller));
              },
            ),
          ),
          SizedBox(height: 12.h),
        ],
      ),
    );
  }

  Widget _addressCard(AddressModel item, AddressController controller) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    item.name,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Row(
                    children: [
                      Icon(
                        item.type == "home"
                            ? Icons.home
                            : Icons.business_center_outlined,
                        size: 14.sp,
                        color: AppColors.profileTextColor,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        item.type.capitalizeFirst ?? '',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: AppColors.profileTextColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  controller.initForEdit(item);
                  Get.to(() => AddNewAddressScreen(controller: controller));
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.edit, size: 14.sp),
                      SizedBox(width: 4.w),
                      Text(
                        "addressBook.edit".trns(),
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            item.address,
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColors.profileTextColor,
            ),
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.phone,
                    size: 15.sp,
                    color: AppColors.fieldBorderColor,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    item.phone,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () => _DeleteAddressBottomSheet.show(
                  controller: controller,
                  item: item,
                ),
                child: Container(
                  padding: EdgeInsets.all(6.w),
                  decoration: BoxDecoration(
                    color: AppColors.cancel.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(Icons.delete, color: AppColors.cancel),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DeleteAddressBottomSheet {
  static void show({
    required AddressController controller,
    required AddressModel item,
  }) {
    Get.bottomSheet(
      _DeleteAddressSheetUI(controller: controller, item: item),
      isScrollControlled: true,
      barrierColor: AppColors.black.withValues(alpha: 0.45),
      backgroundColor: AppColors.transparent,
    );
  }
}

class _DeleteAddressSheetUI extends StatelessWidget {
  final AddressController controller;
  final AddressModel item;

  const _DeleteAddressSheetUI({required this.controller, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 18.w,
        right: 18.w,
        top: 10.h,
        bottom: 32.h,
      ),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      child: Obx(
        () => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 35.w,
              height: 5.h,
              decoration: BoxDecoration(
                color: AppColors.textPrimary.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(20.r),
              ),
            ),
            SizedBox(height: 30.h),
            Container(
              padding: EdgeInsets.all(18.w),
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.delete_outline,
                size: 40.sp,
                color: AppColors.error,
              ),
            ),
            SizedBox(height: 18.h),
            Text(
              'addressBook.deleteTitle'.trns(),
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'addressBook.deleteMessage'.trns(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColors.textPrimary60,
                fontWeight: FontWeight.w500,
                height: 1.4,
              ),
            ),
            SizedBox(height: 26.h),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    text: 'addressBook.cancel'.trns(),
                    onPressed: Get.back,
                    backgroundColor: AppColors.transparent,
                    borderColor: AppColors.grey,
                    borderRadius: 12.r,
                    textStyle: TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 16.sp,
                    ),
                  ),
                ),
                SizedBox(width: 14.w),
                Expanded(
                  child: AppButton(
                    text: 'addressBook.delete'.trns(),
                    isLoading: controller.isDeleting.value,
                    onPressed: () => controller.deleteAddress(item),
                    backgroundColor: AppColors.error,
                    borderRadius: 12.r,
                    textStyle: TextStyle(
                      color: AppColors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 16.sp,
                    ),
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
