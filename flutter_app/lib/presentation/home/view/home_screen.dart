import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/presentation/home/widgets/home_bg.dart';
import 'package:xanzu/presentation/home/widgets/kyc_verification_section.dart';

import '../../../common/controller/search_filter_controller/search_filter_controller.dart';
import '../../../common/widgets/exit_dialog/exit_dialog.dart';
import '../../../utils/constants/app_colors.dart';
import '../controller/home_controller.dart';
import '../widgets/app_home_slide.dart';
import '../widgets/best_selling_product_grid_section.dart';
import '../widgets/category_section.dart';
import '../widgets/home_header.dart';
import '../widgets/home_shimmer.dart';
import '../../../common/widgets/common_search_bar/common_search_bar.dart';
import '../widgets/latest_product_grid_section.dart';
import '../widgets/popular_brand_section.dart';
import '../widgets/flash_sale_product_grid_section.dart';
import '../widgets/provider_section.dart';
import '../widgets/trending_product_grid_section.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.onHomeScreenVisible();
    });
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Obx(() {
          if (controller.isLoading.value) {
            return const HomeShimmer();
          }
          return PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, result) async {
              if (didPop) {
                return;
              }
              Get.dialog(ExitDialog());
            },
            child: RefreshIndicator(
              onRefresh: controller.refreshData,
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Stack(
                      fit: StackFit.loose,
                      alignment: Alignment.topCenter,
                      children: [
                        HomeBg(),
                        Column(
                          children: [
                            /// Top spacing
                            SizedBox(height: 50.h),

                            /// Header
                            HomeHeader(),
                            SizedBox(height: 20.h),

                            /// Search bar
                            CommonSearchBar(
                              controller: Get.find<SearchFilterController>(),
                            ),
                            SizedBox(height: 30.h),

                            /// Slider
                            AppHomeSlider(controller: controller),

                            SizedBox(height: 20.h),

                            /// Category
                            CategorySection(controller: controller),
                            SizedBox(height: 30.h),

                            Obx(() {
                              if (!controller.shouldShowKycBanner) {
                                return const SizedBox.shrink();
                              }
                              return Column(
                                children: [
                                  KycVerificationSection(
                                    controller: controller,
                                  ),
                                  SizedBox(height: 17.h),
                                ],
                              );
                            }),
                            FlashSaleProductGrid(controller: controller),
                            SizedBox(height: 12.h),

                            /// Popular Brand
                            PopularBrandSection(controller: controller),
                            SizedBox(height: 30.h),

                            /// Trending Product
                            TrendingProductGrid(controller: controller),
                            SizedBox(height: 12.h),

                            /// provider
                            ProviderSection(controller: controller),
                            SizedBox(height: 30.h),

                            ///Latest Product
                            LatestProductGrid(controller: controller),
                            SizedBox(height: 30.h),

                            /// Best Selling Product
                            BestSellingProductGrid(controller: controller),

                            /// Bottom space
                            SizedBox(height: 90.h),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
