import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_bg/common_bg.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';
import 'package:xanzu/presentation/kyc/view/id_verificatoin.dart';

import '../../../app/routes/routes.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import '../../authentication/logout/view/log_out_screen.dart';
import '../../language/view/language_screen.dart';
import '../controller/profile_controller.dart';
import '../widgets/profile_menu_item.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Stack(
          children: [
            CommonBg(),

            /// PROFILE INFO
            Column(
              children: [
                CommonHeader(
                  title: "profile_settings.title".trns(),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 15.h),
                CircleAvatar(
                  radius: 46.r,
                  backgroundColor: AppColors.white,
                  child: CircleAvatar(
                    radius: 42.r,
                    backgroundImage: NetworkImage(
                      controller.userController.user.value?.avatar ?? '',
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  controller.userController.user.value?.firstName ?? '',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  controller.userController.user.value?.email ?? '',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.profileTextColor,
                  ),
                ),
                SizedBox(height: 12.h),
                Container(
                  margin: EdgeInsets.all(18.w),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    children: [
                      /// MENU ITEMS
                      ProfileMenuItem(
                        icon: AppImages.profileSettings,
                        title: 'profile_settings.setting'.trns(),
                        onTap: () => Get.toNamed(BaseRoute.profileSettings),
                      ),
                      ProfileMenuItem(
                        icon: AppImages.changePassword,
                        title: 'profile_settings.changePassword'.trns(),
                        onTap: () =>
                            Get.toNamed(BaseRoute.settingsPasswordChange),
                      ),
                      if (controller.settingsController.isKycVerified.value)
                        ProfileMenuItem(
                          icon: AppImages.idVerification,
                          title: 'profile_settings.idVerification'.trns(),
                          onTap: () => Get.to(() => IdVerificationScreen()),
                        ),
                      if (controller.settingsController.isFaVerified.value)
                        ProfileMenuItem(
                          icon: AppImages.twoFa,
                          title: 'profile_settings.2faVerification'.trns(),
                          onTap: () => Get.toNamed(BaseRoute.twoFaVerification),
                        ),
                      ProfileMenuItem(
                        icon: AppImages.languageIcon,
                        title: 'profile_settings.language'.trns(),
                        onTap: () => showLanguageBottomSheet(context),
                      ),
                      ProfileMenuItem(
                        icon: AppImages.logout,
                        title: 'profile_settings.logout'.trns(),
                        isLogout: true,
                        showDivider: false,
                        onTap: () => LogoutBottomSheet.show(),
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
    );
  }
}
