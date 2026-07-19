import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';

import '../../../../common/widgets/common_header/common_header.dart';
import '../../../../common/widgets/extension/translation_extension.dart';
import '../controller/two_fa_verification_controller.dart';
import '../widgets/enable_disable_two_fa_screen.dart';
import '../widgets/generate_two_fa.dart';
import '../widgets/two_fa_verification_shimmer.dart';

class TwoFaVerification extends GetView<TwoFaVerificationController> {
  const TwoFaVerification({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Obx(() {
        return Column(
          children: [
            CommonHeader(title: "twoFaVerificationPage.title".trns()),
            if (controller.isLoading.value) ...[
              Expanded(
                child: TwoFaVerificationShimmer(
                  showGenerateLayout: controller.shouldShowGenerateScreen,
                ),
              ),
            ] else ...[
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      controller.shouldShowGenerateScreen
                          ? Generate2FaScreen(controller: controller)
                          : TwoFactorSecurityScreen(controller: controller),
                    ],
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
