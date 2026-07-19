import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/presentation/my_order/widgets/order_card.dart';

import '../controller/my_order_controller.dart';

class OrderList extends GetView<MyOrderController> {
  const OrderList({super.key});
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ListView.builder(
        controller: controller.scrollController,
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        itemCount: controller.orders.length,
        itemBuilder: (context, index) {
          return OrderCard(order: controller.orders[index], index: index);
        },
      ),
    );
  }
}
