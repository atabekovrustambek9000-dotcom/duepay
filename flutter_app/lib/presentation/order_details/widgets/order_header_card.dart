import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:xanzu/presentation/all_product_review/view/add_review_screen.dart';
import 'package:xanzu/utils/constants/image_string.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../controller/order_details_controller.dart';
import 'order_step.dart';

class OrderHeaderCard extends GetView<OrderDetailsController> {
  const OrderHeaderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final order = controller.details;
      final items = order?.items ?? [];

      return Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: controller.toggleSteps,
              child: Row(
                children: [
                  SvgPicture.asset(
                    AppImages.orderDemo,
                    height: 50.h,
                    width: 50.w,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              '${"order_details.order".trns()} ${controller.orderTitle}',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14.sp,
                              ),
                            ),
                            SizedBox(width: 7.w),
                            InkWell(
                              onTap: controller.copyToClipboard,
                              child: Icon(
                                Icons.copy_rounded,
                                color: AppColors.textfieldLevelColor,
                                size: 19.sp,
                              ),
                            ),
                          ],
                        ),
                        if (controller.shouldShowDeliveryTime) ...[
                          SizedBox(height: 5.h),
                          Text(
                            '${"order_details.deliveryTime".trns()} ${controller.estimatedDeliveryText}',
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: AppColors.profileTextColor,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Icon(
                    controller.isExpanded.value
                        ? Icons.expand_less
                        : Icons.expand_more,
                    size: 25.sp,
                    color: AppColors.profileTextColor,
                  ),
                ],
              ),
            ),
            if (controller.isExpanded.value) ...[
              if (controller.shouldShowTrackingSteps) ...[
                SizedBox(height: 20.h),
                const OrderTrackingSteps(),
                SizedBox(height: 20.h),
                const Divider(
                  height: 1,
                  thickness: 1,
                  color: AppColors.borderColor,
                ),
              ],
              if (controller.shouldShowCourierInfo) ...[
                SizedBox(height: 20.h),
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.green.shade100,
                      child: Image.network(
                        order?.deliveryInfo?.courier?.logo ?? '',
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) {
                          return const Icon(Icons.send);
                        },
                      ),
                    ),
                    SizedBox(width: 14.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            controller.courierName,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14.sp,
                            ),
                          ),
                          Text(
                            order?.deliveryInfo?.courier?.description ?? '--',
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.profileTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              controller.trackingId,
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (controller.trackingLink.isNotEmpty) ...[
                              SizedBox(width: 8.w),
                              InkWell(
                                onTap: controller.openTrackingLink,
                                child: Icon(
                                  Icons.open_in_new_rounded,
                                  size: 18.sp,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ],
                        ),

                        Text(
                          'order_details.trackingNumber'.trns(),
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 12.sp,
                            color: AppColors.profileTextColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                const Divider(
                  height: 1,
                  thickness: 1,
                  color: AppColors.borderColor,
                ),
              ],
              SizedBox(height: 20.h),
              Text(
                '${"order_details.product".trns()} (${items.length})',
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 16.h),
              ...items.map((item) {
                final deliveredItems = item.deliveredItems ?? const [];
                final shouldShowDeliveredItems =
                    (item.deliveredItemsCount ?? 0) != 0 &&
                    deliveredItems.isNotEmpty;

                return Padding(
                  padding: EdgeInsets.only(bottom: 16.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 40.h,
                            width: 40.w,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              border: Border.all(color: AppColors.borderColor),
                              borderRadius: BorderRadius.circular(7.r),
                            ),
                            child: item.productImage != null
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(7.r),
                                    child: Image.network(
                                      item.productImage.toString(),
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, _, _) {
                                        return const Icon(
                                          Icons.broken_image_rounded,
                                          color: AppColors.textfieldLevelColor,
                                        );
                                      },
                                    ),
                                  )
                                : const Icon(Icons.image_outlined),
                          ),
                          SizedBox(width: 14.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.productName ?? '--',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14.sp,
                                  ),
                                ),
                                Text(
                                  '\$${item.unitPrice ?? '0.00'} X ${item.quantity ?? 0} = \$${item.totalPrice ?? '0.00'}',
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.fieldBorderColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (controller.shouldShowReviewButton)
                            GestureDetector(
                              onTap: () => Get.to(
                                () => AddReviewScreen(
                                  orderNumber: order?.orderNumber ?? 0,
                                  orderItemId: item.id ?? 0,
                                  productName: item.productName ?? '',
                                ),
                              ),
                              child: Text(
                                'order_details.rateReview'.trns(),
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.sp,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                        ],
                      ),
                      if (shouldShowDeliveredItems) ...[
                        SizedBox(height: 20.h),
                        Text(
                          'order_details.deliveredItems'.trns(),
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.fieldBorderColor,
                          ),
                        ),
                        SizedBox(height: 6.h),
                        ...deliveredItems.map(
                          (deliveredItem) => Padding(
                            padding: EdgeInsets.only(bottom: 10.h),
                            child: _DeliveredItemTile(
                              value: deliveredItem.data ?? '--',
                              onCopy: () => controller.copyDeliveredItem(
                                deliveredItem.data ?? '',
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              }),
              if (items.isEmpty)
                Text(
                  'empty.productEmpty'.trns(),
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.profileTextColor,
                  ),
                ),
            ],
          ],
        ),
      );
    });
  }
}

class _DeliveredItemTile extends StatelessWidget {
  final String value;
  final VoidCallback onCopy;

  const _DeliveredItemTile({required this.value, required this.onCopy});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        SizedBox(width: 12.w),
        InkWell(
          onTap: onCopy,
          borderRadius: BorderRadius.circular(16.r),
          child: Container(
            width: 36.w,
            height: 36.h,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.copy_rounded,
              size: 20.sp,
              color: AppColors.profileTextColor,
            ),
          ),
        ),
      ],
    );
  }
}
