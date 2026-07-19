import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/presentation/home/controller/home_controller.dart';
import 'package:xanzu/presentation/settings/widgets/settings_menu.dart';
import 'package:xanzu/utils/constants/image_string.dart';

import '../../../app/routes/routes.dart';
import '../../../common/widgets/common_bg/common_bg.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/snackbar/snackbar_helper.dart';
import '../../custom_bottom_navbar/controller/bottom_navbar_controller.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) async {
            if (didPop) {
              return;
            }
            Get.find<BottomNavController>().currentIndex.value = 0;
          },
          child: SingleChildScrollView(
            child: Stack(
              children: [
                CommonBg(),
                Column(
                  children: [
                    SizedBox(height: 50.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 18.w),
                      child: Column(
                        children: [
                          SettingsMenu(
                            icon: AppImages.home,
                            title: "home.sideMenu.home".trns(),
                            trailing: SizedBox.shrink(),
                            onTap: () =>
                                Get.find<BottomNavController>()
                                        .currentIndex
                                        .value =
                                    0,
                          ),
                          SettingsMenu(
                            icon: AppImages.product,
                            title: "home.sideMenu.allProduct".trns(),
                            trailing: SizedBox.shrink(),
                            onTap: () => Get.toNamed(BaseRoute.productScreen),
                          ),
                          SettingsMenu(
                            icon: AppImages.order,
                            title: "home.sideMenu.myOrder".trns(),
                            trailing: SizedBox.shrink(),
                            onTap: () => Get.toNamed(BaseRoute.myOrder),
                          ),
                          SettingsMenu(
                            icon: AppImages.cart,
                            title: "home.sideMenu.myCart".trns(),
                            trailing: SizedBox.shrink(),
                            onTap: () => Get.toNamed(BaseRoute.cart),
                          ),
                          SettingsMenu(
                            icon: AppImages.wishList,
                            title: "home.sideMenu.wishlist".trns(),
                            trailing: SizedBox.shrink(),
                            onTap: () => Get.toNamed(BaseRoute.wishlist),
                          ),
                          SettingsMenu(
                            icon: AppImages.deposit,
                            title: "home.sideMenu.deposit".trns(),
                            trailing: SizedBox.shrink(),
                            onTap: () {
                              if (!controller.isAddMoneyActive) {
                                ToastService.showError(
                                  'empty.depositInactive'.trns(),
                                );
                                return;
                              }
                   
                              if (controller.kycNotVerified &&
                                  !controller.isAddMoneyKycActive) {
                                ToastService.showError(
                                  'empty.kycBuyerNotActive'.trns(),
                                );
                                return;
                              }

                              Get.toNamed(BaseRoute.addMoney);
                            },
                          ),
                          SettingsMenu(
                            icon: AppImages.notification,
                            title: "home.sideMenu.notification".trns(),
                            trailing: SizedBox.shrink(),
                            onTap: () => Get.toNamed(BaseRoute.allNotification),
                          ),
                          SettingsMenu(
                            icon: AppImages.transaction,
                            title: "home.sideMenu.transaction".trns(),
                            trailing: SizedBox.shrink(),
                            onTap: () => Get.toNamed(BaseRoute.allTransaction),
                          ),
                          SettingsMenu(
                            icon: AppImages.supportTicket,
                            title: "home.sideMenu.supportTicket".trns(),
                            trailing: SizedBox.shrink(),
                            onTap: () => Get.toNamed(BaseRoute.myTicket),
                          ),
                          SettingsMenu(
                            icon: AppImages.inviteIcon,
                            title: "home.sideMenu.inviteFriend".trns(),
                            trailing: SizedBox.shrink(),
                            onTap: () => Get.toNamed(BaseRoute.referral),
                          ),

                          SettingsMenu(
                            icon: AppImages.settings,
                            title: "home.sideMenu.settings".trns(),
                            trailing: SizedBox.shrink(),
                            onTap: () => Get.toNamed(BaseRoute.settings),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 100.h),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
