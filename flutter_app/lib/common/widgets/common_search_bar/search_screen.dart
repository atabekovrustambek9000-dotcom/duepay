import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/presentation/product/widgets/product_type_shimmer.dart';

import '../../../presentation/wishlist/controller/wishlist_controller.dart';
import '../../controller/search_filter_controller/search_filter_controller.dart';
import '../../model/local_product_attribute_model.dart';
import '../common_header/common_header.dart';
import '../common_product_card/common_product_card.dart';
import '../common_page/common_page.dart';
import '../common_filter/filter_screen.dart';
import '../empty_screen/empty_screen.dart';
import '../../../utils/helper/spin_loader.dart';
import '../../../app/routes/routes.dart';
import '../../../utils/constants/app_colors.dart';
import '../extension/translation_extension.dart';
import 'common_search_bar.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final SearchFilterController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.find<SearchFilterController>();
  }

  @override
  Widget build(BuildContext context) {
    final wishlistController = Get.find<WishlistController>();
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          controller.resetAllState();
        }
      },
      child: CommonPage(
        child: Column(
          children: [
            CommonHeader(
              title: "home.search".trns(),
              scrollElevation: 1,
              onPressed: () {
                controller.resetAllState();
                Get.back();
              },
            ),
            Expanded(
              child: Column(
                children: [
                  SizedBox(height: 16.h),
                  CommonSearchBar(
                    controller: controller,
                    enableRedirect: false,
                    autofocus: true,
                    onFilterTap: () {
                      Get.to(
                        () => FilterScreen(
                          controller: controller,
                          fromSearch: true,
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 12.h),
                  Obx(
                    () => controller.isAiSearchMode.value
                        ? Padding(
                            padding: EdgeInsets.fromLTRB(18.w, 0, 18.w, 8.h),
                            child: Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(1.1.r),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF7C3AED),
                                        Color(0xFF0EA5E9),
                                        Color(0xFF44F1A6),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(100.r),
                                  ),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10.w,
                                      vertical: 6.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF081A27),
                                      borderRadius: BorderRadius.circular(
                                        100.r,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          width: 20.r,
                                          height: 20.r,
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            gradient: LinearGradient(
                                              colors: [
                                                Color(0xFF8B5CF6),
                                                Color(0xFF22D3EE),
                                                Color(0xFF44F1A6),
                                              ],
                                            ),
                                          ),
                                          child: Icon(
                                            Icons.auto_awesome_rounded,
                                            size: 12.sp,
                                            color: AppColors.white,
                                          ),
                                        ),
                                        SizedBox(width: 6.w),
                                        Text(
                                          'home.aiSearchMode'.trns(),
                                          style: TextStyle(
                                            color: AppColors.white,
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 0.2,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),

                  Expanded(
                    child: Obx(() {
                      final shouldShowSearchResults =
                          controller.isShowingSearchResults.value;
                      final products = shouldShowSearchResults
                          ? controller.searchProducts
                          : controller.defaultProducts;
                      final isLoading = shouldShowSearchResults
                          ? controller.isSearchLoading.value
                          : controller.isDefaultProductsLoading.value;

                      if (isLoading && products.isEmpty) {
                        return ProductTypeShimmer(showTopList: false);
                      }

                      if (products.isEmpty) {
                        return EmptyScreen.empty(
                          title: "empty.productEmpty".trns(),
                        );
                      }

                      return NotificationListener<ScrollNotification>(
                        onNotification: (notification) {
                          if (shouldShowSearchResults &&
                              notification.metrics.pixels >=
                                  notification.metrics.maxScrollExtent - 200) {
                            controller.loadMoreSearch();
                          }
                          return false;
                        },
                        child: GridView.builder(
                          padding: EdgeInsets.only(
                            left: 18.w,
                            right: 18.w,
                            bottom: 32.h,
                            top: 15.h,
                          ),
                          itemCount: products.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 18.w,
                                mainAxisSpacing: 18.h,
                                childAspectRatio: 0.7,
                              ),
                          itemBuilder: (context, index) {
                            final product = products[index];
                            final productId = product.id?.toString() ?? '';
                            return Obx(
                              () => CommonProductCard(
                                title: product.productName ?? '',
                                imageUrl: product.thumbnail ?? '',
                                price: product.finalPrice ?? '0.00',
                                oldPrice: product.price ?? '0.00',
                                discountText: product.discountText ?? '0% off',
                                hasDiscount: product.hasDiscount ?? false,
                                onTap: () {
                                  final productId = product.id;
                                  if (productId != null) {
                                    Get.toNamed(
                                      BaseRoute.productDetailScreen,
                                      arguments: {'id': productId},
                                    );
                                  }
                                },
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
                                          product.shippingInfo?.charge ??
                                          '0.00',
                                      chargeType:
                                          product.shippingInfo?.chargeType ??
                                          'fixed',
                                      redirectUrl: product.redirectUrl,
                                      type: product.type ?? '',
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
                              ),
                            );
                          },
                        ),
                      );
                    }),
                  ),
                  Obx(
                    () =>
                        controller.isShowingSearchResults.value &&
                            controller.isSearchLoadingMore.value
                        ? SpinLoader.loader(size: 60)
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
