import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:xanzu/utils/snackbar/snackbar_helper.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../../../common/widgets/webview_screen/webview_screen.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';

class ProviderInfo extends StatelessWidget {
  const ProviderInfo({
    super.key,
    required this.name,
    required this.description,
    required this.websiteUrl,
    required this.isLoading,
    required this.hasProvider,
  });

  final String name;
  final String description;
  final String websiteUrl;
  final bool isLoading;
  final bool hasProvider;

  @override
  Widget build(BuildContext context) {
    if (isLoading && !hasProvider) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        Text(
          name,
          style: TextStyle(
            color: AppColors.white,
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          description.isEmpty ? 'empty.noDescription'.trns() : description,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.white,
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 20.h),
        GestureDetector(
          onTap: websiteUrl.isEmpty
              ? () {
                  ToastService.showError('productDetails.noWebsite'.trns());
                }
              : () {
                  Get.to(
                    () => WebViewScreen(paymentUrl: websiteUrl, title: name),
                  );
                },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'productDetails.visitStore'.trns(),
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 4.w),
              SvgPicture.asset(
                AppImages.linkIcon,
                colorFilter: const ColorFilter.mode(
                  AppColors.primary,
                  BlendMode.srcIn,
                ),
                height: 16.h,
                width: 16.w,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
