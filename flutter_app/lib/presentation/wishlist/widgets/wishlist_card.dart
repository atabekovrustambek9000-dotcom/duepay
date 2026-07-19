import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';
import 'package:xanzu/common/widgets/common_network_image/common_network_image.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/utils/snackbar/snackbar_helper.dart';

import '../../../app/routes/routes.dart';
import '../../../common/widgets/webview_screen/webview_screen.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import '../../my_cart/controller/cart_controller.dart';
import '../controller/wishlist_controller.dart';
import '../model/wishlist_model.dart';
import 'wishlist_attribute_bottom_sheet.dart';

class WishlistCard extends StatelessWidget {
  final WishlistItem item;

  const WishlistCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<WishlistController>();
    final cartController = Get.find<CartController>();
    final redirectUrl = item.redirectUrl;

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: [
          Row(
            children: [
              /// Product image
              Container(
                height: 55.h,
                width: 52.h,
                padding: EdgeInsets.all(4.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(color: AppColors.borderColor),
                ),
                child: CommonNetworkImage(
                  imageUrl: item.image,
                  fit: BoxFit.cover,
                  borderRadius: BorderRadius.circular(5.r),
                  errorBorderRadius: BorderRadius.circular(5.r),
                ),
              ),
              SizedBox(width: 12.w),

              /// Title & price
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      '\$${item.price}',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              /// Heart icon
              GestureDetector(
                onTap: () => controller.toggleFavorite(item),
                child: Container(
                  padding: EdgeInsets.all(6.r),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.textfieldHintColor.withValues(
                          alpha: 0.2,
                        ),
                        blurRadius: 5.0,
                        spreadRadius: 2.0,
                      ),
                    ],
                  ),
                  child: SvgPicture.asset(
                    AppImages.favoriteIcon,
                    height: 15.h,
                    width: 15.w,
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                      item.isFavorite ? AppColors.error : AppColors.textPrimary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 12.h),
          Row(
            children: [
              /// Details
              Expanded(
                child: AppButton(
                  text: "home.details".trns(),
                  borderRadius: 10.r,
                  onPressed: () {
                    Get.toNamed(
                      BaseRoute.productDetailScreen,
                      arguments: {'id': item.id},
                    );
                  },
                  height: 36.h,
                  backgroundColor: AppColors.textPrimary.withValues(
                    alpha: 0.06,
                  ),
                ),
              ),

              SizedBox(width: 12.w),

              redirectUrl == null
                  ? Expanded(
                      child: AppButton(
                        text: "home.addToCart".trns(),
                        borderRadius: 10.r,
                        onPressed: () async {
                          if (item.attributes.isEmpty) {
                            final deliveryCharge = controller
                                .calculateDeliveryChargeText(
                                  amount: item.price,
                                  charge: item.charge,
                                  chargeType: item.chargeType,
                                );
                            await cartController.addToCart(
                              cartController.fromProduct(
                                id: item.id,
                                title: item.title,
                                image: item.image,
                                type: item.type,
                                price: item.price,
                                deliveryCharge: deliveryCharge,
                                availableQuantity: item.quantity,
                              ),
                            );
                            ToastService.showSuccess(
                              'productDetails.addedToCart'.trns(),
                            );
                            return;
                          }

                          await showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: AppColors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(28.r),
                              ),
                            ),
                            builder: (_) {
                              return WishlistAttributeBottomSheet(item: item);
                            },
                          );
                        },
                        height: 36.h,
                        backgroundColor: AppColors.success,
                      ),
                    )
                  : Expanded(
                      child: AppButton(
                        text: 'home.buyNow'.trns(),
                        height: 36.h,

                        onPressed: () {
                          Get.to(
                            () => WebViewScreen(
                              paymentUrl: redirectUrl,
                              title: item.title,
                            ),
                          );
                        },
                      ),
                    ),
            ],
          ),
        ],
      ),
    );
  }
}
