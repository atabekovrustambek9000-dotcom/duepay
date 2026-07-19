import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/presentation/my_wallet/controller/wallet_controller.dart';
import 'package:xanzu/presentation/my_wallet/widgets/all_upcoming_installment_screen.dart';
import 'package:xanzu/presentation/my_wallet/widgets/upcoming_installment_group_card.dart';

class UpcomingInstallmentSection extends StatelessWidget {
  const UpcomingInstallmentSection({super.key, required this.controller});

  final WalletController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.upcomingInstallments.isEmpty) {
        return const SizedBox.shrink();
      }

      final installments = controller.upcomingInstallments.toList();
      final previewItems = installments.take(3).toList();

      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: UpcomingInstallmentGroupCard(
          installments: previewItems,
          showAllVisible: controller.hasMoreUpcomingInstallments,
          onShowAll: () {
            Get.to(() => AllUpcomingInstallmentScreen(controller: controller));
            controller.fetchUpcomingInstallmentsPage();
          },
          onPayNow: (item) => controller.gotoInstallmentPayment(item),
        ),
      );
    });
  }
}
