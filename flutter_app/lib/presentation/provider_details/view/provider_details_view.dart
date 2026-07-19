import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../../../app/routes/routes.dart';
import '../../../common/model/local_product_attribute_model.dart';
import '../../../common/widgets/app_section_heading/app_section_heading.dart';
import '../../../common/widgets/common_product_card/common_product_card.dart';
import '../../../common/widgets/empty_screen/empty_screen.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../product/widgets/product_type_shimmer.dart';
import '../../wishlist/controller/wishlist_controller.dart';
import '../controller/provider_details_controller.dart';
import '../widgets/provider_details_header.dart';

class ProviderDetailsView extends GetView<ProviderDetailsController> {
  const ProviderDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlistController = Get.find<WishlistController>();
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          const ProviderDetailsHeader(),
          SizedBox(height: 18.h),

          Obx(() {
            if (controller.isLoading.value) {
              return const Expanded(child: ProductTypeShimmer());
            }
            if (controller.listings.isEmpty) {
              return Expanded(
                child: EmptyScreen.empty(title: 'empty.productEmpty'.trns()),
              );
            }
            return Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppSectionHeading(text: 'home.product'.trns()),
                  SizedBox(height: 12.h),
                  Expanded(
                    child: GridView.builder(
                      padding: EdgeInsets.symmetric(
                        horizontal: 18.w,
                        vertical: 10.h,
                      ),
                      itemCount: controller.listings.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 18.w,
                        mainAxisSpacing: 18.h,
                        childAspectRatio: 0.7,
                      ),
                      itemBuilder: (_, index) {
                        final product = controller.listings[index];
                        final productId = product.id?.toString() ?? '';
                        return Obx(
                          () => CommonProductCard(
                            title: product.productName ?? '',
                            imageUrl: product.thumbnail ?? '',
                            price: product.finalPrice ?? '0.00',
                            oldPrice: product.price ?? '0.00',
                            hasDiscount: product.hasDiscount ?? false,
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
                                      product.finalPrice?.toString() ?? '0.00',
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
                              if (product.id != null) {
                                Get.toNamed(
                                  BaseRoute.productDetailScreen,
                                  arguments: {'id': product.id},
                                );
                              }
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
