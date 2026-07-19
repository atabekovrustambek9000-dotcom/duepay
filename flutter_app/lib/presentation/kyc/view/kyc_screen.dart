import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';

import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/empty_screen/empty_screen.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../controller/kyc_controller.dart';
import '../widgets/kyc_shimmer.dart';
import '../widgets/kyc_status_screen.dart';
import '../widgets/kyc_step_screen.dart';

class KycScreen extends GetView<KycController> {
  const KycScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Obx(() {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonHeader(
              title: "kycVerification.title".trns(),
              trailing: IconButton(
                onPressed: controller.gotoKycHistory,
                icon: const Icon(Icons.access_time_outlined),
              ),
            ),
            if (controller.isLoading.value) ...[
              Expanded(child: KycShimmer()),
            ] else if (controller.kycValidation.value == 1) ...[
              Expanded(child: KycStatusScreen.status()),
            ] else if (controller.kycList.isEmpty) ...[
              Expanded(child: EmptyScreen.empty()),
            ] else ...[
              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.only(left: 18.w),
                child: Text(
                  "kycVerification.selectOption".trns(),
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: controller.loadKyc,
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.all(18.w),
                    itemCount: controller.kycList.length,
                    itemBuilder: (_, index) {
                      final kyc = controller.kycList[index];
                      return Padding(
                        padding: EdgeInsets.only(bottom: 20.h),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color: AppColors.textPrimary.withValues(
                              alpha: 0.03,
                            ),
                          ),
                          child: ListTile(
                            onTap: () {
                              controller.selectKyc(kyc);
                              Get.to(
                                () => KycStepScreen(controller: controller),
                              );
                            },
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 8.h,
                            ),
                            leading: Image.network(
                              kyc.icon ?? "",
                              height: 24.h,
                              width: 24.w,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Icon(
                                    Icons.error,
                                    color: AppColors.error,
                                    size: 20.sp,
                                  ),
                            ),
                            title: Text(
                              kyc.name ?? "",
                              style: TextStyle(
                                letterSpacing: 0,
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                              color: AppColors.textPrimary,
                              size: 16.w,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50.r),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ],
        );
      }),
    );
  }
}
