import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/common_button/app_button.dart';
import '../../../../common/widgets/extension/translation_extension.dart';
import '../../../../utils/constants/app_colors.dart';
import '../controller/log_out_controller.dart';

class LogoutBottomSheet {
  static void show() {
    Get.bottomSheet(
      _LogoutSheetUI(),
      isScrollControlled: true,
      barrierColor: AppColors.black.withValues(alpha: 0.45),
      backgroundColor: AppColors.transparent,
    );
  }
}

class _LogoutSheetUI extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final LogOutController controller = Get.isRegistered<LogOutController>()
        ? Get.find<LogOutController>()
        : Get.put<LogOutController>(LogOutController());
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
              Icons.logout_rounded,
              size: 40.sp,
              color: AppColors.error,
            ),
          ),
          SizedBox(height: 18.h),

          /// Title
          Text(
            "logout.title".trns(),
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
            "logout.message".trns(),
            textAlign: TextAlign.center,
            style: TextStyle(
              letterSpacing: 0,
              fontSize: 14.sp,
              color: AppColors.textPrimary60,
              fontWeight: FontWeight.w500,
              height: 1.4,
            ),
          ),
          SizedBox(height: 26.h),

          /// Buttons Row
          Row(
            children: [
              Expanded(
                child: AppButton(
                  text: 'logout.cancel'.trns(),
                  onPressed: () => Get.back(),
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
              Obx(
                () => Expanded(
                  child: AppButton(
                    text: 'logout.confirm'.trns(),
                    isLoading: controller.isLoading.value,
                    onPressed: controller.logOut,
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
              ),
            ],
          ),
        ],
      ),
    );
  }
}
