import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/presentation/payment_option/widgets/step_content.dart';

import '../../../utils/constants/app_colors.dart';
import '../controller/payment_option_controller.dart';
import '../widgets/header_section.dart';
import '../widgets/payment_step_tabbar.dart';

class PaymentOptionScreen extends GetView<PaymentOptionsController> {
  const PaymentOptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeaderSection(),
            SizedBox(height: 20.h),

            /// Step Tab Bar
            const PaymentStepTabBar(),
            StepContent(),
          ],
        ),
      ),
    );
  }
}
