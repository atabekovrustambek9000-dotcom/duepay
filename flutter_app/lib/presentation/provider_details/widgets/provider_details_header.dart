import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/common_network_image/common_network_image.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import '../controller/provider_details_controller.dart';
import 'provider_details_shimmer.dart';
import 'provider_info.dart';

class ProviderDetailsHeader extends GetView<ProviderDetailsController> {
  const ProviderDetailsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final provider = controller.provider.value;
      final isLoading = controller.isLoading.value;

      if (isLoading) {
        return SizedBox(height: 383.h, child: ProviderDetailsShimmer());
      }
      return SizedBox(
        height: 383.h,
        width: double.infinity,
        child: Stack(
          clipBehavior: Clip.none,
          fit: StackFit.expand,
          children: [
            CommonNetworkImage(
              imageUrl: provider?.coverImage?.trim() ?? '',
              placeholder: Image.asset(
                AppImages.providerBg,
                key: key,
                height: 383.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,

                  colors: [
                    Colors.black.withValues(alpha: 0.05),
                    Colors.black.withValues(alpha: 0.10),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 125.h,
              left: 0,
              right: 0,
              child: CommonNetworkImage(
                imageUrl: provider?.image?.trim() ?? '',
                height: 90.h,
                width: 90.w,
                fit: BoxFit.contain,
              ),
            ),
            CommonHeader(
              title: '',
              color: AppColors.white,
              brightness: Brightness.light,
            ),
            Positioned(
              top: 230.h,
              left: 30.w,
              right: 30.w,
              child: ProviderInfo(
                name: provider?.name ?? '',
                description: provider?.description ?? '',
                websiteUrl: provider?.websiteUrl?.trim() ?? '',
                isLoading: isLoading,
                hasProvider: provider != null,
              ),
            ),
          ],
        ),
      );
    });
  }
}
