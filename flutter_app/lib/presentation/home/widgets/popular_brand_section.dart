import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/app/routes/routes.dart';
import 'package:xanzu/common/widgets/app_section_heading/app_section_heading.dart';
import 'package:xanzu/common/widgets/common_network_image/common_network_image.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../controller/home_controller.dart';

class PopularBrandSection extends StatelessWidget {
  const PopularBrandSection({super.key, required this.controller});

  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSectionHeading(
          text: 'home.brand'.trns(),
          onPressed: () => Get.toNamed(BaseRoute.popularBrand),
        ),
        SizedBox(height: 16.h),

        SizedBox(
          height: 44.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: controller.popularBrands.length,
            padding: EdgeInsets.symmetric(horizontal: 18.w),
            separatorBuilder: (_, _) => SizedBox(width: 12.w),
            itemBuilder: (context, index) {
              final brands = controller.popularBrands[index];
              return GestureDetector(
                onTap: () {
                  final brandId = brands.id;
                  if (brandId == null) return;

                  Get.toNamed(
                    BaseRoute.productTypeScreen,
                    arguments: {'brandId': brandId, 'title': brands.name ?? ''},
                  );
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CommonNetworkImage(
                        imageUrl: brands.image ?? '',
                        height: 24.h,
                        width: 24.w,
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        brands.name ?? '',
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
