import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/app_section_heading/app_section_heading.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';
import 'package:xanzu/presentation/all_transaction/widgets/transaction_tile.dart';
import 'package:xanzu/utils/constants/app_colors.dart';
import '../../../common/widgets/empty_screen/empty_screen.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/image_string.dart';
import '../../custom_bottom_navbar/controller/bottom_navbar_controller.dart';
import '../controller/wallet_controller.dart';
import '../widgets/my_wallet_page_shimmer.dart';
import '../widgets/upcoming_installment_section.dart';
import '../widgets/wallet_transaction_screen.dart';

class MyWalletScreen extends StatelessWidget {
  const MyWalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<WalletController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) async {
          if (didPop) {
            return;
          }
          Get.find<BottomNavController>().currentIndex.value = 0;
        },
        child: RefreshIndicator(
          onRefresh: () => controller.refreshWalletData(),
          child: Obx(() {
            if (controller.isLoading.value ||
                controller.isInstallmentsLoading.value) {
              return const MyWalletPageShimmer();
            }

            return CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Stack(
                    children: [
                      Image.asset(AppImages.walletBg, width: double.infinity),
                      Column(
                        children: [
                          CommonHeader(
                            title: "myWallet.title".trns(),
                            color: AppColors.white,
                            brightness: Brightness.light,
                            showBackArrow: false,
                            toolbarHeight: 30.0,
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 65.h),
                            child: Column(
                              children: [
                                Text(
                                  'myWallet.mainBalance'.trns(),
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  controller.balance.value,
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: 30.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 20.h)),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 18.w),
                    child: Row(
                      children: [
                        Expanded(
                          child: AppButton(
                            text: "myWallet.deposit".trns(),
                            onPressed: () => controller.gotoDeposit(),
                            height: 48.h,
                            prefixIcon: SvgPicture.asset(
                              AppImages.topUpIcon,
                              colorFilter: const ColorFilter.mode(
                                AppColors.bottomNavBackground,
                                BlendMode.srcIn,
                              ),
                            ),
                            textStyle: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        SizedBox(width: 24.w),
                        Expanded(
                          child: AppButton(
                            text: "myWallet.vCard".trns(),
                            onPressed: () => controller.gotoVirtualCard(),
                            height: 48.h,
                            textStyle: TextStyle(
                              color: AppColors.white,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            backgroundColor: AppColors.bottomNavBackground,
                            prefixIcon: SvgPicture.asset(
                              AppImages.virtualCardIcon,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 20.h)),
                SliverToBoxAdapter(
                  child: UpcomingInstallmentSection(controller: controller),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 16.h)),
                SliverToBoxAdapter(
                  child: AppSectionHeading(
                    text: 'myWallet.recentTransaction'.trns(),
                    onPressed: () => Get.to(
                      () => WalletTransactionScreen(controller: controller),
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 8.h)),
                if (controller.transactions.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyScreen.empty(
                      title: 'empty.allTransactionEmpty'.trns(),
                    ),
                  )
                else
                  SliverPadding(
                    padding: EdgeInsets.only(
                      left: 18.w,
                      right: 18.w,
                      bottom: 100.h,
                    ),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final item = controller.transactions[index];
                        return TransactionTile(transaction: item);
                      }, childCount: controller.transactions.length),
                    ),
                  ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
