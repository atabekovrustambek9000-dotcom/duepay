import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/presentation/virtual_card/controller/virtual_card_controller.dart';
import 'package:xanzu/presentation/virtual_card/widgets/apply_card_field_list_section.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../../../app/routes/routes.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/image_string.dart';

class CardStatusPage extends StatelessWidget {
  const CardStatusPage({super.key, this.rejectTitle, this.status});

  final String? rejectTitle;
  final String? status;

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Column(
        children: [
          CommonHeader(title: ''),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  status == "pending"
                      ? AppImages.pendingIcon
                      : status == "onhold"
                      ? AppImages.onHoldIcon
                      : status == "rejected"
                      ? AppImages.rejectIcon
                      : AppImages.successIcon,
                  height: 62.h,
                ),
                SizedBox(height: 20.h),
                Text(
                  status == "pending"
                      ? 'virtualCard.pendingStatus'.trns()
                      : status == "onhold"
                      ? 'virtualCard.heldStatus'.trns()
                      : status == "rejected"
                      ? rejectTitle ?? 'virtualCard.rejectedStatus'.trns()
                      : 'virtualCard.successStatus'.trns(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  '${"virtualCard.applicationStatus".trns()}: ${status ?? ""}',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.fieldBorderColor,
                  ),
                ),
              ],
            ),
          ),
          Stack(
            children: [
              Transform.flip(
                flipY: true,
                child: Image.asset(AppImages.commonBg, height: 230.h),
              ),
              Positioned(
                left: 18.w,
                right: 18.w,
                bottom: 40.h,
                child: AppButton(
                  text: status == "pending" || status == "onhold"
                      ? "virtualCard.done".trns()
                      : status == "rejected"
                      ? "virtualCard.reApply".trns()
                      : "virtualCard.done".trns(),
                  onPressed: status == "pending" || status == "onhold"
                      ? () => Get.offAllNamed(BaseRoute.dashboard)
                      : () => Get.to(
                          () => ApplyCardFieldListSection(
                            controller: Get.find<VirtualCardController>(),
                          ),
                          arguments: true,
                        ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
