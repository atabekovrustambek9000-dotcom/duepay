import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/common/widgets/empty_screen/empty_screen.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../../common/widgets/common_header/common_header.dart';
import '../controller/wishlist_controller.dart';
import '../widgets/wishlist_card.dart';

class WishlistScreen extends GetView<WishlistController> {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Obx(
        () => Column(
          children: [
            CommonHeader(title: "home.wishlist".trns()),
            if (controller.wishlistItems.isEmpty) ...[
              Expanded(child: EmptyScreen.empty()),
            ] else ...[
              Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.all(18.w),
                  itemCount: controller.wishlistItems.length,
                  separatorBuilder: (_, _) => SizedBox(height: 18.h),
                  itemBuilder: (_, index) {
                    return WishlistCard(item: controller.wishlistItems[index]);
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
