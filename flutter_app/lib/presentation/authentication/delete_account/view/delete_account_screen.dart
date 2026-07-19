import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/auth_text_field/auth_text_field.dart';
import '../../../../common/widgets/common_button/app_button.dart';
import '../../../../common/widgets/extension/translation_extension.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/validators/form_validation.dart';
import '../controller/delete_account_controller.dart';

class DeleteAccountBottomSheet {
  static void show() {
    Get.bottomSheet(
      _DeleteAccountSheetUI(),
      isScrollControlled: true,
      barrierColor: AppColors.black.withValues(alpha: 0.45),
      backgroundColor: AppColors.transparent,
    );
  }
}

class _DeleteAccountSheetUI extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final DeleteAccountController controller =
        Get.isRegistered<DeleteAccountController>()
        ? Get.find<DeleteAccountController>()
        : Get.put<DeleteAccountController>(DeleteAccountController());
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
        () => Form(
          key: controller.formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// drag handle
              Container(
                width: 35.w,
                height: 5.h,
                decoration: BoxDecoration(
                  color: AppColors.textPrimary.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20.r),
                ),
              ),
              SizedBox(height: 30.h),

              /// Logout Icon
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

              /// Title
              Text(
                "deleteAccount.title".trns(),
                style: TextStyle(
                  letterSpacing: 0,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 8.h),

              /// Description
              Text(
                "deleteAccount.message".trns(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  letterSpacing: 0,
                  fontSize: 14.sp,
                  color: AppColors.textPrimary60,
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                ),
              ),
              SizedBox(height: 16.h),
              AuthTextField(
                hintText: "deleteAccount.deleteReason".trns(),
                showIcon: false,
                maxLines: 3,
                contentHorizontalPadding: 16.w,
                controller: controller.reasonController,
                validator: (value) => FormValidation.validateCustomField(
                  value,
                  "deleteAccount.deleteReasonHint".trns(),
                ),
              ),
              SizedBox(height: 26.h),

              /// Buttons Row
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      text: 'deleteAccount.cancel'.trns(),
                      onPressed: () {
                        controller.reasonController.clear();
                        Get.back();
                      },
                      backgroundColor: AppColors.transparent,
                      borderColor: AppColors.grey,
                      borderRadius: 12.r,
                      textStyle: TextStyle(
                        letterSpacing: 0,
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                      ),
                    ),
                  ),
                  SizedBox(width: 14.w),

                  /// YES BUTTON
                  Expanded(
                    child: AppButton(
                      text: 'deleteAccount.confirm'.trns(),
                      isLoading: controller.isLoading.value,
                      onPressed: () {
                        controller.deleteAccount();
                      },
                      backgroundColor: AppColors.error,
                      borderRadius: 12.r,
                      textStyle: TextStyle(
                        letterSpacing: 0,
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
      ),
    );
  }
}
