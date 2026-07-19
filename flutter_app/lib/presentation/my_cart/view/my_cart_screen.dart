import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';

import '../../../common/widgets/empty_screen/empty_screen.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../controller/cart_controller.dart';
import '../model/cart_item.dart';
import '../widgets/cart_bottom_section.dart';
import '../widgets/cart_item_card.dart';

class MyCartScreen extends GetView<CartController> {
  const MyCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Stack(
        children: [
          /// Cart list
          Padding(
            padding: EdgeInsets.only(bottom: 165.h),
            child: Obx(
              () => Column(
                children: [
                  CommonHeader(title: 'setting.cart'.trns()),
                  if (controller.cartItems.isEmpty) ...[
                    Expanded(child: EmptyScreen.empty()),
                  ] else ...[
                    Expanded(
                      child: ListView(
                        padding: EdgeInsets.all(18.w),
                        children: [
                          if (controller.hasPhysicalItems)
                            _CartTypeSection(
                              title: 'setting.physicalProduct'.trns(),
                              items: controller.physicalItems,
                            ),
                          if (controller.hasPhysicalItems &&
                              controller.hasDigitalItems)
                            SizedBox(height: 18.h),
                          if (controller.hasDigitalItems)
                            _CartTypeSection(
                              title: 'setting.digitalProduct'.trns(),
                              items: controller.digitalItems,
                            ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),

          /// Bottom payment section
          Obx(
            () => controller.cartItems.isEmpty
                ? const SizedBox()
                : CartBottomSection(),
          ),
        ],
      ),
    );
  }
}

class _CartTypeSection extends StatelessWidget {
  final String title;
  final List<CartItem> items;

  const _CartTypeSection({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
        ),
        SizedBox(height: 14.h),
        ...items.asMap().entries.map((entry) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: entry.key == items.length - 1 ? 0 : 18.h,
            ),
            child: CartItemCard(item: entry.value),
          );
        }),
      ],
    );
  }
}
