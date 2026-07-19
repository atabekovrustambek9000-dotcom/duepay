import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/common/widgets/empty_screen/empty_screen.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../controller/order_details_controller.dart';
import '../widgets/order_details_shimmer.dart';
import '../widgets/order_header_card.dart';
import '../widgets/order_summary_card.dart';

class OrderDetailsScreen extends GetView<OrderDetailsController> {
  const OrderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Column(
        children: [
          CommonHeader(title: "order_details.title".trns()),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const OrderDetailsShimmer();
              }

              if (controller.details == null) {
                return EmptyScreen.empty(title: 'order_details.empty'.trns());
              }

              return SingleChildScrollView(
                padding: EdgeInsets.all(18.w),
                child: Column(
                  children: [
                    const OrderHeaderCard(),
                    SizedBox(height: 30.h),
                    OrderSummaryCard(controller: controller),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
