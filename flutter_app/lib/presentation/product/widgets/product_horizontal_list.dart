import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../app/routes/routes.dart';
import '../../../common/model/local_product_attribute_model.dart';
import '../../../common/widgets/common_product_card/common_product_card.dart';
import '../../wishlist/controller/wishlist_controller.dart';
import '../model/product_response_model.dart';

class ProductHorizontalList extends StatelessWidget {
  const ProductHorizontalList({super.key, required this.products});

  final List<Listing> products;

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) return const SizedBox.shrink();
    final wishlistController = Get.find<WishlistController>();
    return SizedBox(
      height: 213.h,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        scrollDirection: Axis.horizontal,
        itemCount: products.length,
        separatorBuilder: (_, _) => SizedBox(width: 17.w),
        itemBuilder: (context, index) {
          final product = products[index];
          final productId = product.id?.toString() ?? '';
          return Obx(
            () => CommonProductCard(
              title: product.productName ?? '',
              imageUrl: product.thumbnail ?? '',
              hasDiscount: product.hasDiscount ?? false,
              price: product.finalPrice ?? "0.00",
              oldPrice: product.price ?? "0.00",
              discountText: product.discountText ?? "0% off",
              width: Get.size.width / 2 - 27.w,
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
                    type: product.type ?? '',
                    oldPrice: product.price?.toString(),
                    redirectUrl: product.redirectUrl,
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
            ),
          );
        },
      ),
    );
  }
}
