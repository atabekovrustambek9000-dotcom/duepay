import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/common/widgets/empty_screen/empty_screen.dart';
import 'package:xanzu/presentation/my_wallet/controller/wallet_controller.dart';
import 'package:xanzu/presentation/my_wallet/widgets/all_upcoming_installment_shimmer.dart';
import 'package:xanzu/presentation/my_wallet/widgets/upcoming_installment_group_card.dart';
import 'package:xanzu/utils/constants/app_colors.dart';
import 'package:xanzu/utils/helper/spin_loader.dart';

import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/extension/translation_extension.dart';

class AllUpcomingInstallmentScreen extends StatelessWidget {
  const AllUpcomingInstallmentScreen({
    super.key,
    required this.controller,
  });

  final WalletController controller;

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Column(
        children: [
          CommonHeader(title: 'myWallet.upcomingInstallment'.trns()),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => controller.fetchUpcomingInstallmentsPage(),
              child: Obx(() {
                if (controller.isUpcomingInstallmentsPageLoading.value &&
                    controller.allUpcomingInstallments.isEmpty) {
                  return const AllUpcomingInstallmentShimmer();
                }

                if (controller.allUpcomingInstallments.isEmpty) {
                  return ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.6,
                        child: EmptyScreen.empty(
                          title: 'allTransaction.noTransaction'.trns(),
                        ),
                      ),
                    ],
                  );
                }

                return ListView.separated(
                  controller: controller.upcomingInstallmentScrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.all(18.w),
                  itemCount:
                      controller.allUpcomingInstallments.length +
                      (controller.isUpcomingInstallmentsLoadingMore.value
                          ? 1
                          : 0),
                  separatorBuilder: (_, _) => SizedBox(height: 14.h),
                  itemBuilder: (context, index) {
                    if (index == controller.allUpcomingInstallments.length) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: Center(child: SpinLoader.loader(size: 60)),
                      );
                    }

                    final item = controller.allUpcomingInstallments[index];
                    return Container(
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(18.r),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.textPrimary.withValues(alpha: 0.06),
                            blurRadius: 22,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: UpcomingInstallmentCard(
                        installment: item,
                        onPayNow: () => controller.gotoInstallmentPayment(item),
                      ),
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
