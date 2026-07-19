import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/app/routes/routes.dart';
import 'package:xanzu/common/widgets/app_section_heading/app_section_heading.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/presentation/home/controller/home_controller.dart';
import 'package:xanzu/common/widgets/common_product_card/common_product_card.dart';
import 'package:xanzu/presentation/wishlist/controller/wishlist_controller.dart';
import 'package:xanzu/common/model/local_product_attribute_model.dart';

import '../../product/controller/product_controller.dart';

class BestSellingProductGrid extends StatelessWidget {
  const BestSellingProductGrid({super.key, required this.controller});

  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    final wishlistController = Get.find<WishlistController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSectionHeading(
          text: 'home.bestSellingProduct'.trns(),
          onPressed: () => controller.onSeeAll(ProductListType.bestSelling),
        ),
        GridView.builder(
          shrinkWrap: true,
          padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.bestSellingProducts.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 18.w,
            mainAxisSpacing: 18.h,
            childAspectRatio: 0.7,
          ),
          itemBuilder: (context, index) {
            final product = controller.bestSellingProducts[index];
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
                      price: product.finalPrice?.toString() ?? '0.00',
                      charge: product.shippingInfo?.charge ?? '0.00',
                      chargeType: product.shippingInfo?.chargeType ?? 'fixed',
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
      ],
    );
  }
}
