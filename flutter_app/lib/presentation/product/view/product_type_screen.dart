import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/common/widgets/empty_screen/empty_screen.dart';
import 'package:xanzu/utils/helper/spin_loader.dart';

import '../../../app/routes/routes.dart';
import '../../../common/controller/search_filter_controller/search_filter_controller.dart';
import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/common_product_card/common_product_card.dart';
import '../../../common/widgets/common_search_bar/common_search_bar.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../common/model/local_product_attribute_model.dart';
import '../../../utils/constants/app_colors.dart';
import '../../wishlist/controller/wishlist_controller.dart';
import '../controller/product_controller.dart';
import '../widgets/product_type_shimmer.dart';

class ProductTypeScreen extends GetView<ProductController> {
  const ProductTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    controller.ensureTypeContext(Get.arguments);
    final wishlistController = Get.find<WishlistController>();
    return CommonPage(
      child: Column(
        children: [
          CommonHeader(title: controller.typeTitle.value, scrollElevation: 1),
          Expanded(
            child: Column(
              children: [
                SizedBox(height: 16.h),
                CommonSearchBar(controller: Get.find<SearchFilterController>()),
                SizedBox(height: 20.h),
                _buildCategoryChips(),
                SizedBox(height: 12.h),
                Expanded(
                  child: Obx(() {
                    if (controller.isTypeLoading.value) {
                      return ProductTypeShimmer(
                        showTopList: controller.showTopList.value,
                      );
                    }
                    if (controller.typeProducts.isEmpty) {
                      return EmptyScreen.empty(
                        title: "empty.productEmpty".trns(),
                      );
                    }

                    return NotificationListener<ScrollNotification>(
                      onNotification: (notification) {
                        controller.onTypeScroll(notification.metrics);
                        return false;
                      },
                      child: GridView.builder(
                        padding: EdgeInsets.all(18.w),
                        itemCount: controller.typeProducts.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 18.w,
                          mainAxisSpacing: 18.h,
                          childAspectRatio: 0.7,
                        ),
                        itemBuilder: (context, index) {
                          final product = controller.typeProducts[index];
                          final productId = product.id?.toString() ?? '';
                          return Obx(
                            () => CommonProductCard(
                              title: product.productName ?? '',
                              imageUrl: product.thumbnail ?? '',
                              price: product.finalPrice ?? '0.00',
                              oldPrice: product.price ?? '0.00',
                              discountText: product.discountText ?? '0% off',
                              isFavorite: productId.isNotEmpty
                                  ? wishlistController.isFavorite(productId)
                                  : false,
                              onFavoriteTap: () {
                                if (productId.isEmpty) return;
                                wishlistController.toggleFavorite(
                                  wishlistController.fromProduct(
                                    id: productId,
                                    title: product.productName ?? '',
                                    image: product.thumbnail ?? '',
                                    price:
                                        product.finalPrice?.toString() ??
                                        '0.00',
                                    charge:
                                        product.shippingInfo?.charge ?? '0.00',
                                    chargeType:
                                        product.shippingInfo?.chargeType ??
                                        'fixed',
                                    type: product.type ?? '',
                                    redirectUrl: product.redirectUrl,
                                    oldPrice: product.price?.toString(),
                                    discountText: product.discountText,
                                    hasDiscount: product.hasDiscount ?? false,
                                    quantity: product.quantity ?? 0,
                                    attributes:
                                        LocalProductAttributeMapper.fromProductAttributes(
                                          product.attributes,
                                        ),
                                  ),
                                );
                              },
                              onTap: () {
                                final productId = product.id;
                                if (productId != null) {
                                  Get.toNamed(
                                    BaseRoute.productDetailScreen,
                                    arguments: {'id': productId},
                                  );
                                }
                              },
                              hasDiscount: product.hasDiscount ?? false,
                            ),
                          );
                        },
                      ),
                    );
                  }),
                ),
                Obx(
                  () => controller.isTypeLoadingMore.value
                      ? SpinLoader.loader(size: 60)
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChips() {
    return Obx(() {
      if (controller.typeCategories.isEmpty) {
        return const SizedBox.shrink();
      }

      return SizedBox(
        height: 40.h,
        child: ListView.separated(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          scrollDirection: Axis.horizontal,
          itemCount: controller.typeCategories.length + 1,
          separatorBuilder: (_, _) => SizedBox(width: 10.w),
          itemBuilder: (context, index) {
            if (index == 0) {
              final isSelected = controller.selectedCategoryId.value == 0;
              return _categoryChip(
                label: 'allTransaction.all'.trns(),
                isSelected: isSelected,
                onTap: () => controller.selectCategory(0),
              );
            }

            final category = controller.typeCategories[index - 1];
            final id = category.id ?? 0;
            final isSelected = controller.selectedCategoryId.value == id;
            return _categoryChip(
              label: category.name ?? '',
              isSelected: isSelected,
              onTap: () => controller.selectCategory(id),
            );
          },
        ),
      );
    });
  }

  Widget _categoryChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.chipBgColor : AppColors.white,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.disableColor,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
