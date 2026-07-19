import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/app/routes/routes.dart';
import 'package:xanzu/common/widgets/app_section_heading/app_section_heading.dart';
import 'package:xanzu/common/widgets/common_network_image/common_network_image.dart';
import 'package:xanzu/presentation/home/controller/home_controller.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';

class ProviderSection extends StatelessWidget {
  const ProviderSection({super.key, required this.controller});

  final HomeController controller;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSectionHeading(
          text: 'home.provider'.trns(),
          onPressed: () => Get.toNamed(BaseRoute.allProvider),
        ),
        SizedBox(height: 16.h),
        SizedBox(
          height: 88.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: controller.providers.length,
            padding: EdgeInsets.symmetric(horizontal: 18.w),
            separatorBuilder: (_, _) => SizedBox(width: 12.w),
            itemBuilder: (context, index) {
              final providerItem = controller.providers[index];
              return GestureDetector(
                onTap: () {
                  Get.toNamed(
                    BaseRoute.providerDetails,
                    arguments: {'providerId': providerItem.id},
                  );
                },
                child: Container(
                  width: 88.w,
                  padding: EdgeInsets.all(10.r),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CommonNetworkImage(
                        imageUrl: providerItem.image ?? '',
                        width: 40.w,
                      ),
                      SizedBox(height: 7.w),
                      Text(
                        providerItem.name ?? '',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
