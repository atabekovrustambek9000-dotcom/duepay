import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';

import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/empty_screen/empty_screen.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import '../../../common/widgets/transaction_shimmer/transaction_shimmer.dart';
import '../../../utils/helper/spin_loader.dart';
import '../controller/all_transaction_controller.dart';
import '../widgets/filter_bottom_sheet.dart';
import '../widgets/transaction_tile.dart';

class AllTransactionScreen extends GetView<AllTransactionController> {
  const AllTransactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Column(
        children: [
          CommonHeader(
            title: "allTransaction.title".trns(),
            trailing: GestureDetector(
              onTap: () {
                Get.bottomSheet(
                  const FilterBottomSheet(),
                  isScrollControlled: true,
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

          Expanded(
            child: RefreshIndicator(
              onRefresh: () => controller.refreshData(),
              child: Obx(() {
                return CustomScrollView(
                  controller: controller.scrollController,
                  slivers: [
                    if (controller.isFirstLoad.value) ...[
                      SliverToBoxAdapter(
                        child: TransactionShimmer(
                          itemCount: 10,
                          padding: EdgeInsets.all(18.w),
                        ),
                      ),
                    ] else ...[
                      SliverToBoxAdapter(child: SizedBox(height: 25.h)),
                      _buildTransactionSlivers(),
                      _buildLoadMoreIndicator(),
                    ],
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionSlivers() {
    return Obx(() {
      final transactions = controller.transactions;
      if (controller.isFirstLoad.value) {
        return SliverToBoxAdapter(
          child: TransactionShimmer(
            itemCount: 10,
            padding: EdgeInsets.all(18.w),
          ),
        );
      }
      if (transactions.isEmpty) {
        return SliverFillRemaining(
          hasScrollBody: false,
          child: EmptyScreen.empty(title: "empty.allTransactionEmpty".trns()),
        );
      }
      return SliverPadding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        sliver: SliverList.builder(
          itemCount: transactions.length,
          itemBuilder: (_, i) => TransactionTile(transaction: transactions[i]),
        ),
      );
    });
  }

  Widget _buildLoadMoreIndicator() {
    return Obx(() {
      if (controller.isLoadMore.value) {
        return SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0),
            child: Center(child: SpinLoader.loader(size: 60)),
          ),
        );
      }
      return const SliverToBoxAdapter(child: SizedBox.shrink());
    });
  }
}
