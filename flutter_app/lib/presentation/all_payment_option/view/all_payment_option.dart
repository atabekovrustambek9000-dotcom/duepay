import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/app/routes/routes.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';
import 'package:xanzu/presentation/all_payment_option/widgets/header_section.dart';
import 'package:xanzu/presentation/all_payment_option/widgets/payment_method_tile.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../controller/all_payment_option_controller.dart';
import '../widgets/all_payment_option_shimmer.dart';

class AllPaymentOption extends GetView<AllPaymentOptionController> {
  const AllPaymentOption({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Obx(
        () => controller.isLoading.value
            ? const AllPaymentOptionShimmer()
            : SingleChildScrollView(
                child: Column(
                  children: [
                    AllPaymentHeaderSection(controller: controller),
                    SizedBox(height: 12.h),
                    AllPaymentMethodTile(controller: controller),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 18.0.w,
                        vertical: 30.h,
                      ),
                      child: AppButton(
                        text: "paymentOptions.pay".trns(),
                        onPressed: () {
                          final args = Map<String, dynamic>.from(
                            controller.sourceArguments,
                          );
                          args.addAll({
                            "selectedSpirit": controller.selectedSplit.value,
                            "isBnpl": true,
                          });

                          Get.toNamed(BaseRoute.paymentOption, arguments: args);
                        },
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
