import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common/model/local_product_attribute_model.dart';
import '../../../common/widgets/common_button/app_button.dart';
import '../../../common/widgets/common_network_image/common_network_image.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/snackbar/snackbar_helper.dart';
import '../../my_cart/controller/cart_controller.dart';
import '../controller/wishlist_controller.dart';
import '../model/wishlist_model.dart';

class WishlistAttributeBottomSheet extends StatefulWidget {
  final WishlistItem item;

  const WishlistAttributeBottomSheet({super.key, required this.item});

  @override
  State<WishlistAttributeBottomSheet> createState() =>
      _WishlistAttributeBottomSheetState();
}

class _WishlistAttributeBottomSheetState
    extends State<WishlistAttributeBottomSheet> {
  late final Map<String, String> selectedAttributes;

  WishlistItem get item => widget.item;

  @override
  void initState() {
    super.initState();
    selectedAttributes = Map<String, String>.from(
      LocalProductAttributeMapper.initialSelection(item.attributes),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isOutOfStock = availableQuantity <= 0;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(
          left: 18.w,
          right: 18.w,
          top: 12.h,
          bottom: 20.h,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 48.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: AppColors.borderColor,
                  borderRadius: BorderRadius.circular(30.r),
                ),
              ),
            ),
            SizedBox(height: 22.h),
            Row(
              children: [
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
                Expanded(
                  child: Text(
                    item.title,
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 22.h),
            ...item.attributes.entries.map(_buildAttributeGroup),
            if (item.attributes.isNotEmpty) SizedBox(height: 22.h),
            AppButton(
              text: isOutOfStock
                  ? 'productDetails.outOfStock'.trns()
                  : 'home.addToCart'.trns(),
              onPressed: isOutOfStock ? () {} : _handleAddToCart,
              backgroundColor: isOutOfStock
                  ? AppColors.disableColor
                  : AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAttributeGroup(
    MapEntry<String, List<LocalProductAttributeOption>> entry,
  ) {
    final title = entry.key;
    final options = entry.value;

    return Padding(
      padding: EdgeInsets.only(bottom: 18.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$title:',
            style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 12.h),
          Wrap(
            spacing: 12.w,
            runSpacing: 12.h,
            children: options.map((option) {
              final isSelected = selectedAttributes[title] == option.name;
              final isOutOfStock = option.qty <= 0;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedAttributes[title] = option.name;
                  });
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.chipBgColor : AppColors.white,
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.borderColor,
                    ),
                  ),
                  child: Text(
                    isOutOfStock
                        ? '${option.name} ${'productDetails.outOfStock'.trns()}'
                        : option.name,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w500,
                      color: isOutOfStock
                          ? AppColors.textSecondary
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  int get availableQuantity {
    if (item.quantity <= 0) {
      return 0;
    }

    final selectedQty = item.attributes.entries.map((entry) {
      final selectedOption = LocalProductAttributeMapper.selectedOption(
        item.attributes,
        entry.key,
        selectedAttributes[entry.key],
      );
      return selectedOption?.qty ?? 0;
    }).toList();

    if (selectedQty.isEmpty) {
      return item.quantity;
    }

    return selectedQty.fold(
      item.quantity,
      (currentMin, qty) => qty < currentMin ? qty : currentMin,
    );
  }

  double get totalPrice {
    final attributesPrice = item.attributes.entries.fold(0.0, (sum, entry) {
      final selectedOption = LocalProductAttributeMapper.selectedOption(
        item.attributes,
        entry.key,
        selectedAttributes[entry.key],
      );

      return sum +
          LocalProductAttributeMapper.parseAmount(
            selectedOption?.finalPrice ?? selectedOption?.price,
          );
    });

    return LocalProductAttributeMapper.parseAmount(item.price) +
        attributesPrice;
  }

  Future<void> _handleAddToCart() async {
    if (availableQuantity <= 0) {
      ToastService.showError('productDetails.stockOut'.trns());
      return;
    }

    final cartController = Get.find<CartController>();
    final wishlistController = Get.find<WishlistController>();
    final totalPriceText = totalPrice.toStringAsFixed(2);
    final deliveryCharge = wishlistController.calculateDeliveryChargeText(
      amount: totalPriceText,
      charge: item.charge,
      chargeType: item.chargeType,
    );
    await cartController.addToCart(
      cartController.fromProduct(
        id: item.id,
        title: item.title,
        image: item.image,
        type: item.type,
        price: totalPriceText,
        deliveryCharge: deliveryCharge,
        selectedAttributes: selectedAttributes,
        selectedAttributeIds: selectedAttributeIds,
        availableQuantity: availableQuantity,
      ),
    );
    ToastService.showSuccess('productDetails.addedToCart'.trns());
    if (mounted) {
      Get.back();
    }
  }

  List<String> get selectedAttributeIds {
    final ids = <String>[];

    for (final entry in item.attributes.entries) {
      final selectedOption = LocalProductAttributeMapper.selectedOption(
        item.attributes,
        entry.key,
        selectedAttributes[entry.key],
      );

      final optionId = selectedOption?.id;
      if (optionId != null) {
        ids.add(optionId.toString());
      }
    }

    return ids;
  }
}
