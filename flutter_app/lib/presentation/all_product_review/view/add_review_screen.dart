import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/auth_text_field/auth_text_field.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';

import '../../../backend/secure_api_controller.dart';
import '../../../common/widgets/common_page/common_page.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../controller/add_review_controller.dart';

class AddReviewScreen extends StatefulWidget {
  final int orderNumber;
  final int orderItemId;
  final String productName;

  const AddReviewScreen({
    super.key,
    required this.orderNumber,
    required this.orderItemId,
    required this.productName,
  });

  @override
  State<AddReviewScreen> createState() => _AddReviewScreenState();
}

class _AddReviewScreenState extends State<AddReviewScreen> {
  late final AddReviewController controller;
  late final String tag;

  @override
  void initState() {
    super.initState();
    tag = 'add-review-${widget.orderNumber}-${widget.orderItemId}';
    controller = Get.put(
      AddReviewController(
        secureApiController: Get.find<SecureApiController>(),
        orderNumber: widget.orderNumber,
        orderItemId: widget.orderItemId,
        productName: widget.productName,
      ),
      tag: tag,
    );
  }

  @override
  void dispose() {
    Get.delete<AddReviewController>(tag: tag);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Column(
        children: [
          CommonHeader(title: widget.productName),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(18.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'productDetails.tapToAddReview'.trns(),
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.arrowColor,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Obx(
                    () => Row(
                      children: List.generate(5, (index) {
                        final star = index + 1;
                        final isSelected =
                            star <= controller.selectedRating.value;

                        return GestureDetector(
                          onTap: () => controller.selectRating(star),
                          child: Padding(
                            padding: EdgeInsets.only(right: 4.w),
                            child: Icon(
                              Icons.star_rounded,
                              size: 22.sp,
                              color: isSelected
                                  ? AppColors.warning
                                  : AppColors.disableStarColor,
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  SizedBox(height: 18.h),
                  AuthTextField(
                    hintText: "productDetails.addReview".trns(),
                    controller: controller.reviewController,
                    maxLines: 3,
                    showLevel: false,
                  ),
                  SizedBox(height: 22.h),
                  Obx(() {
                    if (controller.attachments.isEmpty) {
                      return const SizedBox.shrink();
                    }

                    return Wrap(
                      spacing: 20.w,
                      runSpacing: 20.h,
                      children: controller.attachments.map((path) {
                        return _ImagePreviewTile(
                          imagePath: path,
                          onRemove: () => controller.removeAttachment(path),
                        );
                      }).toList(),
                    );
                  }),
                  Obx(
                    () => controller.attachments.isNotEmpty
                        ? SizedBox(height: 18.h)
                        : const SizedBox.shrink(),
                  ),
                  Obx(
                    () => _UploadButton(
                      icon: Icons.photo_outlined,
                      label: controller.attachments.isEmpty
                          ? 'productDetails.uploadPhoto'.trns()
                          : '${controller.attachments.length}/5',
                      onTap: controller.pickAttachments,
                    ),
                  ),
                  SizedBox(height: 22.h),
                  Obx(
                    () => AppButton(
                      text: "productDetails.submitReview".trns(),
                      onPressed: controller.submitReview,
                      height: 40.h,
                      width: 145.w,
                      isLoading: controller.isSubmitting.value,
                    ),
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

class _ImagePreviewTile extends StatelessWidget {
  final String imagePath;
  final VoidCallback onRemove;

  const _ImagePreviewTile({required this.imagePath, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 50.w,
          height: 50.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5.r),
            image: DecorationImage(
              image: FileImage(File(imagePath)),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          right: -8.w,
          top: -8.w,
          child: GestureDetector(
            onTap: onRemove,
            child: Container(
              width: 20.w,
              height: 20.w,
              decoration: BoxDecoration(
                color: AppColors.lightRedColor,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.close, size: 16.sp, color: AppColors.error),
            ),
          ),
        ),
      ],
    );
  }
}

class _UploadButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _UploadButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: DottedBorder(
        options: RoundedRectDottedBorderOptions(
          radius: Radius.circular(7.r),
          color: AppColors.textfieldHintColor,
          strokeWidth: 1.w,
          dashPattern: const [6, 6],
        ),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 14.w),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18.sp, color: AppColors.profileTextColor),
              SizedBox(width: 8.w),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.arrowColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
