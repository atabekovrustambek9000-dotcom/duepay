import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:xanzu/utils/constants/app_colors.dart';
import 'package:xanzu/utils/constants/image_string.dart';

import '../controller/splash_controller.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 86.h,
            left: 0,
            right: 0,
            child: SvgPicture.asset(
              AppImages.splashTopBg,
              width: Get.width,
              height: 184.h,
              fit: BoxFit.cover,
            ),
          ),
          Center(
            child: Image.asset(
              AppImages.appSplashIcon,
              width: 160.w,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
