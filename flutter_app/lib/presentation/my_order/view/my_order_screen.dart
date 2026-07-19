import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:xanzu/app/routes/routes.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/common/widgets/empty_screen/empty_screen.dart';
import 'package:xanzu/utils/helper/spin_loader.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import '../controller/my_order_controller.dart';
import '../widgets/my_order_shimmer.dart';
import '../widgets/order_filter_bottom_sheet.dart';
import '../widgets/order_list.dart';
import '../widgets/order_tabbar.dart';

class MyOrderScreen extends GetView<MyOrderController> {
  const MyOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) {
          return;
        }
        controller.backToHome.value
            ? Get.offAllNamed(BaseRoute.dashboard)
            : Get.back();
      },
      child: CommonPage(
        child: Column(
          children: [
            CommonHeader(
              title: 'setting.myOrder'.trns(),
              backToDashboard: controller.backToHome.value,
              trailing: GestureDetector(
                onTap: () {
                  Get.bottomSheet(
                    OrderFilterBottomSheet(controller: controller),
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                  );
                },
                child: SvgPicture.asset(
                  AppImages.filterIcon,
                  height: 18.h,
                  width: 16.w,
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    AppColors.textPrimary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            const OrderTabBar(),
            SizedBox(height: 16.h),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const MyOrderShimmer();
                }

                if (controller.orders.isEmpty) {
                  return RefreshIndicator(
                    onRefresh: () => controller.loadOrders(reset: true),
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        SizedBox(height: Get.height * 0.2),
                        EmptyScreen.empty(title: 'empty.orderEmpty'.trns()),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () => controller.loadOrders(reset: true),
                  child: const OrderList(),
                );
              }),
            ),
            Obx(
              () => controller.isLoadingMore.value
                  ? SpinLoader.loader(size: 40)
                  : const SizedBox.shrink(),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}
