import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';
import 'package:xanzu/common/widgets/empty_screen/empty_screen.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import '../controller/product_details_controller.dart';
import '../widgets/attribute_section.dart';
import '../widgets/bottom_button_section.dart';
import '../widgets/details_tab_content.dart';
import '../widgets/details_tabbar.dart';
import '../widgets/image_slider_section.dart';
import '../widgets/product_details_shimmer.dart';
import '../widgets/product_info_sectioon.dart';
import '../widgets/quantity_section.dart';

class ProductDetailsScreen extends GetView<ProductDetailsController> {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          Obx(
            () => CommonHeader(
              title: controller.product.value?.productName ?? '',
              scrollElevation: 1,
              textAlign: TextAlign.start,
              trailing: Row(
                children: [
                  Obx(
                    () => _favoriteIconCircle(
                      isFavorite: controller.isFavorite(),
                      onTap: controller.toggleWishlist,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const ProductDetailsShimmer();
              }

              if (controller.product.value == null) {
                return EmptyScreen.empty(title: 'empty.productEmpty'.trns());
              }

              return CustomScrollView(
                slivers: [
                  const SliverToBoxAdapter(child: ImageSliderSection()),
                  SliverToBoxAdapter(
                    child: Container(
                      margin: EdgeInsets.only(top: 20.h),
                      padding: EdgeInsets.only(top: 30.w),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(30.r),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const ProductInfoSection(),
                          _buildAttributeSections(),
                          if (!controller.hasRedirectUrl)
                            const QuantitySelector(),
                          Padding(
                            padding: EdgeInsets.only(
                              left: 18.w,
                              right: 18.w,
                              top: 16.h,
                              bottom: 30.h,
                            ),
                            child: Divider(
                              height: 1.h,
                              color: AppColors.disableColor,
                            ),
                          ),
                          const DetailsTabBar(),
                          const DetailsTabContent(),
                          SizedBox(height: 10.h),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }),
          ),

          /// Fixed bottom buttons
          Obx(() {
            return (controller.isLoading.value ||
                    controller.product.value == null)
                ? const SizedBox.shrink()
                : Container(
                    color: AppColors.white,
                    child: FixedBottomActionBar(controller: controller),
                  );
          }),
        ],
      ),
    );
  }

  Widget _buildAttributeSections() {
    return Obx(() {
      if (controller.attributeKeys.isEmpty) {
        return const SizedBox.shrink();
      }

      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: controller.attributeKeys.map((key) {
          final items = controller.product.value?.attributes?[key] ?? [];
          return AttributeSection(title: key, options: items);
        }).toList(),
      );
    });
  }

  Widget _favoriteIconCircle({required bool isFavorite, VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50.r),
      child: Container(
        height: 35.h,
        width: 35.h,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: SvgPicture.asset(
            AppImages.favoriteIcon,
            height: 17.h,
            width: 17.w,
            colorFilter: ColorFilter.mode(
              isFavorite ? AppColors.error : AppColors.textfieldHintColor,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}
