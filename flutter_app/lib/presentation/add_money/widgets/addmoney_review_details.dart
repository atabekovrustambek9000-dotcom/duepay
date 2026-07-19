import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/presentation/add_money/controller/add_money_controller.dart';
import '../../../common/widgets/common_button/app_button.dart';
import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/extension/string_extension.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../common/widgets/info_tile/info_tile.dart';
import '../../../utils/constants/app_colors.dart';

class AddMoneyReviewDetails extends StatelessWidget {
  const AddMoneyReviewDetails({super.key, required this.controller});

  final AddMoneyController controller;

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Column(
        children: [
          CommonHeader(title: "addMoney.review.title".trns()),
          SizedBox(height: 12.h),
          Padding(
            padding: .all(18.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.disableColor,
                      width: 1.w,
                    ),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InfoTile(
                        label: "addMoney.review.amount".trns(),
                        value:
                            "${controller.amountController.text.trim().toDoubleSafe()?.toStringAsFixed(2)} ${controller.selectedMethod.value?.currency ?? ''}",
                      ),
                      InfoTile(
                        label: "addMoney.review.paymentMethod".trns(),
                        value: controller.selectedMethod.value?.name ?? '',
                      ),
                      InfoTile(
                        label: "addMoney.review.charge".trns(),
                        value:
                            "${controller.charge.value.toStringAsFixed(2)}  ${controller.selectedMethod.value?.currency ?? ''}",
                      ),
                      InfoTile(
                        label: "addMoney.review.total".trns(),
                        value:
                            "${controller.totalAmount.value.toStringAsFixed(2)} ${controller.selectedMethod.value?.currency ?? ''}",
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(bottom: 30, left: 18, right: 18).r,
            child: Obx(
              () => AppButton(
                text: "addMoney.title".trns(),
                isLoading: controller.isSubmitting.value,
                onPressed: controller.submitAddMoney,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
