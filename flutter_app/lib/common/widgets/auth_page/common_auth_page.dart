import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import '../common_button/app_button.dart';

class AuthCommonPage extends StatelessWidget {
  final String title;
  final Widget formContent;
  final VoidCallback onSubmit;
  final String submitText;
  final bool showArrow;
  final bool isLoading;
  final Widget? bottomWidget;
  final Widget? topWidget;
  final bool showWidget;
  final double? spaceBetween;
  final bool hideBottom;
  final Future<void> Function()? onRefresh;
  final VoidCallback? onBack;

  const AuthCommonPage({
    super.key,
    required this.title,
    required this.formContent,
    required this.onSubmit,
    required this.submitText,
    this.showArrow = true,
    this.isLoading = false,
    this.bottomWidget,
    this.topWidget,
    this.showWidget = false,
    this.spaceBetween,
    this.hideBottom = false,
    this.onRefresh,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: onRefresh ?? () async {},
          child: SingleChildScrollView(
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: 70.0.h,
                    left: 32.w,
                    right: 32.w,
                    bottom: 32.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Image.asset(
                          AppImages.companyLogo,
                          height: 20.h,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(height: spaceBetween ?? 70.h),
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(height: 30.h),
                          formContent,
                          SizedBox(height: 40.h),
                          if (hideBottom == false) ...[
                            AppButton(
                              text: submitText,
                              isLoading: isLoading,
                              onPressed: onSubmit,
                            ),
                            SizedBox(height: 20.h),
                            ?bottomWidget,
                          ],
                        ],
                      ),
                    ],
                  ),
                ),

                if (showArrow)
                  Positioned(
                    top: 12.h,
                    left: 32.w,
                    child: GestureDetector(
                      onTap: onBack ?? () => Get.back(),
                      child: Container(
                        padding: EdgeInsets.all(11.r),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.textfieldColor,
                          borderRadius: BorderRadius.circular(8.w),
                        ),
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 16.sp,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                if (topWidget != null)
                  Positioned(top: 12.h, right: 20.w, child: topWidget!),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
