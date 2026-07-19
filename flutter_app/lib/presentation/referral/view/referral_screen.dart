import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';

import '../../../app/routes/routes.dart';
import '../../../common/widgets/common_button/app_button.dart';
import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/extension/string_extension.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import '../controller/referral_controller.dart';
import '../widgets/referral_shimmer.dart';

class ReferralScreen extends GetView<ReferralController> {
  const ReferralScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Obx(() {
        return Column(
          children: [
            CommonHeader(
              title: "referral.title".trns(),
              trailing: GestureDetector(
                onTap: () => Get.toNamed(BaseRoute.referralList),
                child: SvgPicture.asset(
                  AppImages.historyIcon,
                  height: 21.h,
                  width: 21.w,
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    AppColors.textPrimary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),

            if (controller.isLoading.value) ...[
              Expanded(child: ReferralShimmer()),
            ] else ...[
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(18.0.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        padding: EdgeInsets.all(20.w),
                        width: Get.size.width,
                        decoration: BoxDecoration(
                          color: AppColors.bottomNavBackground,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    "${"referral.desc".trns()} ${controller.bonus.value} ${"referral.instantly".trns()}",
                                    style: TextStyle(
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.white,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 12.w),
                                Image.asset(
                                  AppImages.moneyImage,
                                  height: 60.h,
                                  fit: BoxFit.cover,
                                ),
                              ],
                            ),

                            SizedBox(height: 20.h),
                            Container(
                              padding: EdgeInsets.all(12.w),
                              decoration: BoxDecoration(
                                color: AppColors.white.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(14.r),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    controller.referralCode.value,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  SizedBox(width: 63.w),
                                  GestureDetector(
                                    onTap: () {
                                      controller.copyToClipboard();
                                    },
                                    child: Icon(
                                      Icons.copy,
                                      color: AppColors.white,
                                      size: 18.r,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 6.h),
                            Text(
                              "${controller.countDown.value} ${"referral.joiningPeople".trns()}",
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.white.withValues(alpha: 0.8),
                              ),
                            ),
                            SizedBox(height: 20.h),
                            AppButton(
                              text: "referral.shareInvite".trns(),
                              onPressed: () => controller.shareReferralLink(),
                              backgroundColor: AppColors.whiteBg,
                              borderRadius: 100.r,
                              width: 120.w,
                              height: 36.h,
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 30.h),
                      ...List.generate(
                        controller.referral.value?.rules?.length ?? 0,
                        (index) => _stepItem(
                          controller.referral.value!.rules![index].icon ?? '',
                          controller.referral.value!.rules![index].rule ?? '',
                        ),
                      ),
                      SizedBox(height: 30.h),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18.0,
                  vertical: 30.0,
                ),
                child: AppButton(
                  text: "referral.referralTreeButton".trns(),
                  onPressed: () => Get.toNamed(BaseRoute.referralTree),
                ),
              ),
            ],
          ],
        );
      }),
    );
  }

  Widget _stepItem(String icon, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 25.w,
            width: 25.w,
            decoration: BoxDecoration(
              color: icon == "cross" ? AppColors.error : AppColors.success,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                icon == "cross" ? "X" : "✓",
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              text.toReadableText(),
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.arrowColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
