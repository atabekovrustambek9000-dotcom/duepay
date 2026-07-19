import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/app/routes/routes.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/common_network_image/common_network_image.dart';
import '../../../common/widgets/empty_screen/empty_screen.dart';
import '../../../utils/constants/app_colors.dart';
import '../../trending_category/widgets/trending_category_shimmer.dart';
import '../controller/popular_brand_controller.dart';

class PopularBrandScreen extends GetView<PopularBrandController> {
  const PopularBrandScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        await controller.getPopularBrands();
      },
      child: CommonPage(
        child: Column(
          children: [
            CommonHeader(title: 'home.brand'.trns()),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return TrendingCategoryShimmer();
                }
                if (controller.popularBrand.isEmpty) {
                  return EmptyScreen.empty(title: 'empty.brandEmpty'.trns());
                }
                return GridView.builder(
                  padding: EdgeInsets.all(18.w),
                  itemCount: controller.popularBrand.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 18.w,
                    mainAxisSpacing: 18.h,
                    childAspectRatio: 1.1,
                  ),
                  itemBuilder: (context, index) {
                    final brand = controller.popularBrand[index];
                    return GestureDetector(
                      onTap: () {
                        final brandId = brand.id;
                        if (brandId == null) return;

                        Get.toNamed(
                          BaseRoute.productTypeScreen,
                          arguments: {
                            'brandId': brandId,
                            'title': brand.name ?? '',
                          },
                        );
                      },

                      child: Container(
                        alignment: Alignment.center,
                        padding: EdgeInsets.all(10.r),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CommonNetworkImage(
                              imageUrl: brand.image ?? '',
                              height: 40.h,
                              width: 40.w,
                            ),
                            SizedBox(height: 7.w),
                            Text(
                              brand.name ?? '',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
