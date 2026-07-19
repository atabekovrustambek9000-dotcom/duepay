import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';

import '../../../app/routes/routes.dart';
import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/common_network_image/common_network_image.dart';
import '../../../common/widgets/empty_screen/empty_screen.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../controller/trending_category_controller.dart';
import '../widgets/trending_category_shimmer.dart';

class TrendingCategoryScreen extends GetView<TrendingCategoryController> {
  const TrendingCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        await controller.getTrendingCategories();
      },
      child: CommonPage(
        child: Column(
          children: [
            CommonHeader(title: 'home.trendingCategory'.trns()),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return TrendingCategoryShimmer();
                }
                if (controller.trendingCategories.isEmpty) {
                  return EmptyScreen.empty(title: 'empty.trendingEmpty'.trns());
                }
                return GridView.builder(
                  padding: EdgeInsets.all(18.w),
                  itemCount: controller.trendingCategories.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 18.w,
                    mainAxisSpacing: 18.h,
                    childAspectRatio: 1.1,
                  ),
                  itemBuilder: (context, index) {
                    final category = controller.trendingCategories[index];
                    return GestureDetector(
                      onTap: () {
                        final categoryId = category.id;
                        if (categoryId == null) return;

                        Get.toNamed(
                          BaseRoute.productTypeScreen,
                          arguments: {
                            'categoryId': categoryId,
                            'title': category.name,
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
                              imageUrl: category.image ?? '',
                              height: 40.h,
                              width: 40.w,
                              borderRadius: BorderRadius.circular(6.r),
                              errorBorderRadius: BorderRadius.circular(6.r),
                            ),
                            SizedBox(height: 7.w),
                            Text(
                              category.name ?? '',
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
