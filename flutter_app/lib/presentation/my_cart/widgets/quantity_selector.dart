import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/presentation/my_cart/model/cart_item.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../controller/cart_controller.dart';
import 'quantity_button.dart';

class CartQuantitySelector extends StatelessWidget {
  final CartItem item;

  const CartQuantitySelector({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CartController>();

    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          QtyButton(
            icon: Icons.remove,
            onTap: () => controller.decreaseQty(item),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 19.w),
            child: Text(
              '${item.quantity}',
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
            ),
          ),
          QtyButton(
            icon: Icons.add,
            filled: true,
            onTap: () => controller.increaseQty(item),
          ),
        ],
      ),
    );
  }
}
