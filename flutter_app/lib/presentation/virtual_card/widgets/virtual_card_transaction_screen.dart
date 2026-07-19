import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/common/widgets/empty_screen/empty_screen.dart';
import 'package:xanzu/presentation/all_transaction/widgets/transaction_tile.dart';
import 'package:xanzu/utils/helper/spin_loader.dart';

import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../common/widgets/transaction_shimmer/transaction_shimmer.dart';
import '../controller/virtual_card_controller.dart';

class VirtualCardTransactionScreen extends StatelessWidget {
  const VirtualCardTransactionScreen({super.key, required this.controller});

  final VirtualCardController controller;

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Column(
        children: [
          CommonHeader(title: 'virtualCard.cardTransaction'.trns()),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => controller.fetchCardTransactions(),
              child: Obx(() {
                if (controller.isLoading.value) {
                  return TransactionShimmer(
                    itemCount: 10,
                    padding: EdgeInsets.all(18.w),
                  );
                }

                if (controller.transactions.isEmpty) {
                  return ListView(
                    children: [
                      EmptyScreen.empty(
                        title: 'empty.allTransactionEmpty'.trns(),
                      ),
                    ],
                  );
                }

                return ListView.builder(
                  controller: controller.scrollController,
                  padding: EdgeInsets.symmetric(
                    horizontal: 18.w,
                    vertical: 18.h,
                  ),
                  itemCount:
                      controller.transactions.length +
                      (controller.isLoadingMore.value ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == controller.transactions.length) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 20.h),
                        child: Center(child: SpinLoader.loader(size: 60)),
                      );
                    }

                    return TransactionTile(
                      transaction: controller.transactions[index],
                    );
                  },
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
