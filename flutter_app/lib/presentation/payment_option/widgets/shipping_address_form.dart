import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common/widgets/common_button/app_button.dart';
import '../../../common/widgets/empty_screen/empty_screen.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../../address_book/model/address_model.dart';
import '../controller/payment_option_controller.dart';
import 'shipping_address_shimmer.dart';

class ShippingAddressForm extends GetView<PaymentOptionsController> {
  const ShippingAddressForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.addressController.isLoading.value) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: const ShippingAddressShimmer(),
        );
      }

      final addresses = controller.addressController.addresses;
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'paymentOptions.shippingInfo'.trns(),
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                GestureDetector(
                  onTap: controller.openAddAddressScreen,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.add, size: 16.sp),
                        SizedBox(width: 4.w),
                        Text(
                          'paymentOptions.add'.trns(),
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            if (addresses.isEmpty)
              EmptyScreen.empty(title: 'empty.addressEmpty'.trns())
            else
              ListView.separated(
                itemCount: addresses.length,
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                separatorBuilder: (_, _) => SizedBox(height: 16.h),
                itemBuilder: (_, index) {
                  final address = addresses[index];
                  return Obx(
                    () => _AddressSelectionCard(
                      item: address,
                      isSelected:
                          controller.selectedShippingAddress.value?.id ==
                          address.id,
                      onTap: () => controller.selectShippingAddress(address),
                    ),
                  );
                },
              ),
            SizedBox(height: 24.h),
            AppButton(
              text: 'paymentOptions.continuePayment'.trns(),
              onPressed: controller.goToPayment,
            ),
            SizedBox(height: 30.h),
          ],
        ),
      );
    });
  }
}

class _AddressSelectionCard extends StatelessWidget {
  final AddressModel item;
  final bool isSelected;
  final VoidCallback onTap;

  const _AddressSelectionCard({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.borderColor,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.08),
                    blurRadius: 12,
                    spreadRadius: 1,
                  ),
                ]
              : null,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          item.name,
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Icon(
                        item.type == 'home'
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
                  SizedBox(height: 8.h),
                  Text(
                    item.address,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.profileTextColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      Icon(
                        Icons.phone_outlined,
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
                ],
              ),
            ),
            SizedBox(width: 10.w),
            Container(
              height: 22.h,
              width: 22.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? AppColors.textPrimary
                      : AppColors.borderColor,
                ),
              ),
              padding: EdgeInsets.all(4.r),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected
                      ? AppColors.textPrimary
                      : Colors.transparent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
