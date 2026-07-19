import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common/widgets/common_network_image/common_network_image.dart';
import '../../../utils/constants/app_colors.dart';
import '../controller/product_details_controller.dart';

class ImageSliderSection extends GetView<ProductDetailsController> {
  const ImageSliderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final images = controller.galleryImages;
      final total = images.isEmpty ? 1 : images.length;
      return Column(
        children: [
          SizedBox(height: 20.h),
          Container(
            height: 205.h,
            margin: EdgeInsets.symmetric(horizontal: 18.w),
            child: PageView.builder(
              controller: controller.pageController,
              onPageChanged: controller.onPageChanged,
              itemBuilder: (context, index) {
                return CommonNetworkImage(
                  imageUrl: images[index],
                  fit: BoxFit.contain,
                  errorBorderRadius: BorderRadius.circular(20.r),
                  borderRadius: BorderRadius.circular(20.r),
                );
              },
              itemCount: total,
            ),
          ),
          SizedBox(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              total,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: EdgeInsets.symmetric(horizontal: 4.w),
                height: 8.h,
                width: controller.currentIndex.value == index ? 28.w : 8.w,
                decoration: BoxDecoration(
                  color: controller.currentIndex.value == index
                      ? AppColors.textPrimary
                      : AppColors.borderColor,
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}
