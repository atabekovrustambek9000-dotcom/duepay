import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../controller/virtual_card_controller.dart';
import 'apply_card_field_list_section.dart';

class ApplyForCard extends StatelessWidget {
  const ApplyForCard({super.key, required this.controller});
  final VirtualCardController controller;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CommonHeader(title: 'virtualCard.title'.trns()),
        Spacer(),
        Padding(
          padding: EdgeInsets.all(18.0.w),
          child: Column(
            children: [
              Text(
                'virtualCard.applyForCard'.trns(),
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 8.h),
              Text(
                'virtualCard.applyDesc'.trns(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.profileTextColor,
                ),
              ),
              SizedBox(height: 25.h),
              AppButton(
                text: "virtualCard.applyNow".trns(),
                onPressed: () => Get.to(
                  () => ApplyCardFieldListSection(controller: controller),
                ),
              ),
            ],
          ),
        ),
        Spacer(),
      ],
    );
  }
}
