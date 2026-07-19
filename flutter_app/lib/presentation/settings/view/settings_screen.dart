import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/presentation/kyc/view/id_verificatoin.dart';

import '../../../app/routes/routes.dart';
import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import '../../authentication/delete_account/view/delete_account_screen.dart';
import '../../authentication/logout/view/log_out_screen.dart';
import '../../language/view/language_screen.dart';
import '../controller/app_settings_controller.dart';
import '../widgets/settings_menu.dart';

class SettingsScreen extends GetView<AppSettingsController> {
  const SettingsScreen({super.key, this.showBackArrow = false});

  final bool showBackArrow;

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Column(
        children: [
          CommonHeader(title: 'home.sideMenu.settings'.trns()),
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                margin: EdgeInsets.all(18.w),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Column(
                  children: [
                    SettingsMenu(
                      icon: AppImages.profileSettings,
                      title: 'home.sideMenu.profileSettings'.trns(),
                      onTap: () => Get.toNamed(BaseRoute.profileSettings),
                    ),
                    SettingsMenu(
                      icon: AppImages.changePassword,
                      title: 'home.sideMenu.changePassword'.trns(),
                      onTap: () =>
                          Get.toNamed(BaseRoute.settingsPasswordChange),
                    ),
                    if (controller.settingsController.isFaVerified.value ==
                        true)
                      SettingsMenu(
                        icon: AppImages.twoFa,
                        title: 'home.sideMenu.2faVerification'.trns(),
                        onTap: () => Get.toNamed(BaseRoute.twoFaVerification),
                      ),
                    if (controller.settingsController.isKycVerified.value ==
                        true)
                      SettingsMenu(
                        icon: AppImages.idVerification,
                        title: 'home.sideMenu.idVerification'.trns(),
                        onTap: () => Get.to(() => IdVerificationScreen()),
                      ),
                    SettingsMenu(
                      icon: AppImages.idVerification,
                      title: 'home.sideMenu.addressBook'.trns(),
                      onTap: () => Get.toNamed(BaseRoute.addressBook),
                    ),
                    SettingsMenu(
                      icon: AppImages.languageIcon,
                      title: 'home.sideMenu.language'.trns(),
                      onTap: () => showLanguageBottomSheet(context),
                    ),
                    SettingsMenu(
                      icon: AppImages.accountDelete,
                      title: 'setting.deleteAccount'.trns(),
                      onTap: () => DeleteAccountBottomSheet.show(),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              left: 18.w,
              right: 18.w,
              bottom: 30.h,
              top: 10.h,
            ),
            child: AppButton(
              text: "profile_settings.logout".trns(),
              onPressed: () => LogoutBottomSheet.show(),
              backgroundColor: AppColors.error,
              textStyle: TextStyle(
                color: AppColors.white,
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
