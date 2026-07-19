import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common/widgets/app_section_heading/app_section_heading.dart';
import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/empty_screen/empty_screen.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../all_transaction/widgets/transaction_tile.dart';
import '../controller/virtual_card_controller.dart';
import 'card_section.dart';
import 'virtual_card_page_shimmer.dart';
import 'virtual_card_transaction_screen.dart';

class VirtualCardDataSection extends StatelessWidget {
  const VirtualCardDataSection({super.key, required this.controller});

  final VirtualCardController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const VirtualCardPageShimmer();
      }

      return Column(
        children: [
          CommonHeader(title: 'virtualCard.title'.trns(), showBackArrow: false),
          CardSection(controller: controller),
          SizedBox(height: 16.h),
          AppSectionHeading(
            text: 'myWallet.recentTransaction'.trns(),
            onPressed: () => Get.to(
              () => VirtualCardTransactionScreen(controller: controller),
            ),
          ),
          SizedBox(height: 14.h),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => controller.fetchCardTransactions(),
              child: Obx(() {
                if (controller.transactions.isEmpty) {
                  return ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: [
                      EmptyScreen.empty(
                        title: 'empty.allTransactionEmpty'.trns(),
                      ),
                    ],
                  );
                }
                return ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: controller.transactions.length,
                  padding: EdgeInsets.only(
                    left: 18.w,
                    right: 18.w,
                    bottom: 100.h,
                  ),
                  itemBuilder: (BuildContext context, int index) {
                    return TransactionTile(
                      transaction: controller.transactions[index],
                    );
                  },
                );
              }),
            ),
          ),
        ],
      );
    });
  }
}
