import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../../common/widgets/common_network_image/common_network_image.dart';
import '../../my_cart/controller/cart_controller.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import '../controller/home_controller.dart';
import 'package:flutter_svg/svg.dart';

class HomeHeader extends GetView<HomeController> {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 18.w),

      child: Row(
        children: [
          Expanded(
            child: Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'home.welcome'.trns(),
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: AppColors.white,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  CommonNetworkImage(
                    imageUrl: controller.settingsController.siteLogo.value,
                    width: 55.w,
                    color: AppColors.white,
                    placeholder: Image.asset(
                      AppImages.companyLogo,
                      fit: BoxFit.contain,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Obx(
            () => _icon(
              controller.gotoCartScreen,
              isIcon: false,
              child: _cartIcon(cartController.cartItems.isNotEmpty),
            ),
          ),
          SizedBox(width: 14.w),
          _icon(
            controller.gotoProfile,
            isIcon: false,
            child: ClipOval(
              child: CommonNetworkImage(
                imageUrl: controller.userController.user.value?.avatar ?? '',
                fit: BoxFit.cover,
                height: 44.w,
                width: 44.w,
                placeholder: Image.asset(
                  AppImages.demoUser,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _cartIcon(bool hasCartItems) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        SvgPicture.asset(
          AppImages.cart,
          fit: BoxFit.contain,
          height: 20.h,
          width: 20.w,
        ),
        if (hasCartItems)
          Positioned(
            top: -1.h,
            right: -4.w,
            child: Container(
              height: 10.w,
              width: 10.w,
              decoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.white, width: 1.5),
              ),
            ),
          ),
      ],
    );
  }

  Widget _icon(
    FutureOr<void> Function()? onTap, {
    bool isIcon = true,
    Widget? child,
    IconData? icon,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        height: 44.w,
        width: 44.w,
        decoration: const BoxDecoration(
          color: AppColors.white,
          shape: BoxShape.circle,
        ),
        child: isIcon
            ? Icon(icon, size: 25.r, color: AppColors.arrowColor)
            : Center(child: child),
      ),
    );
  }
}
