import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/utils/constants/app_colors.dart';
import 'package:xanzu/utils/constants/image_string.dart';
import '../controller/onboarding_controller.dart';
import '../widgets/onboarding_page.dart';

class OnboardingScreen extends GetView<OnboardingController> {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: Get.height,
        width: Get.width,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImages.onboardingBg),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 30.0.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// Skip
              Padding(
                padding: EdgeInsets.only(right: 16.w, top: 14.h),
                child: Align(
                  alignment: Alignment.topRight,
                  child: OutlinedButton(
                    onPressed: controller.skip,
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColors.white, width: 1.w),
                      backgroundColor: AppColors.grey.withValues(alpha: 0.2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                    ),
                    child: Text(
                      'onboarding.skip'.trns(),
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40.h),
              Obx(
                () => Expanded(
                  child: PageView.builder(
                    controller: controller.pageController,
                    onPageChanged: controller.onPageChanged,
                    itemCount: controller.onboardingPages.length,
                    itemBuilder: (context, index) {
                      final page = controller.onboardingPages[index];
                      return OnboardingPage(
                        image: page.image ?? '',
                        title: page.title ?? '',
                        subtitle: page.description ?? '',
                      );
                    },
                  ),
                ),
              ),

              /// Dots indicator
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    controller.onboardingPages.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: EdgeInsets.symmetric(horizontal: 4.w),
                      height: 9.h,
                      width: controller.currentIndex.value == index
                          ? 32.w
                          : 9.w,
                      decoration: BoxDecoration(
                        color: controller.currentIndex.value == index
                            ? AppColors.textPrimary
                            : AppColors.disableColor,
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 40.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.w),
                child: Obx(
                  () => AppButton(
                    text:
                        controller.currentIndex.value ==
                            controller.onboardingPages.length - 1
                        ? 'onboarding.getStarted'.trns()
                        : 'onboarding.next'.trns(),
                    onPressed: controller.nextPage,
                  ),
                ),
              ),
              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }
}
