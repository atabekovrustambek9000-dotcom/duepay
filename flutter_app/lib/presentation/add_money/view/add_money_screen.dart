import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/auth_text_field/auth_text_field.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/common/widgets/selector_field/selector_field.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../controller/add_money_controller.dart';
import '../widgets/addmoney_custom_field.dart';

class AddMoneyScreen extends GetView<AddMoneyController> {
  const AddMoneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Column(
        children: [
          CommonHeader(title: "addMoney.title".trns()),
          Obx(
            () => Expanded(
              child: Form(
                key: controller.formKey,
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(18.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonSelectorField(
                        label: 'addMoney.gateway'.trns(),
                        hintText: 'addMoney.gateway'.trns(),
                        bottomSheetTitle: 'addMoney.gateway'.trns(),
                        items: controller.allMoneyMethods,
                        selectedItem: controller.selectedMethod,
                        onItemSelected: controller.selectAddMoneyMethod,
                        itemLabelBuilder: (item) =>
                            "${item.name} (${item.currency})",
                        itemIdBuilder: (item) => item.id.toString(),
                        isLoading: controller.isLoadingMethods,
                      ),
                      controller.hasPaymentMethodError.value &&
                              controller.selectedMethod.value == null
                          ? Padding(
                              padding: EdgeInsets.only(left: 8.w, top: 4.h),
                              child: Text(
                                'addMoney.selectAGateway'.trns(),
                                style: TextStyle(
                                  letterSpacing: 0,
                                  color: AppColors.error,
                                  fontSize: 10.sp,
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
                      if (controller.chargeText.value.isNotEmpty) ...[
                        SizedBox(height: 8.h),
                        Text(
                          controller.chargeText.value,
                          style: TextStyle(
                            letterSpacing: 0,
                            color: AppColors.error,
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                      SizedBox(height: 20.h),
                      AuthTextField(
                        hintText: 'addMoney.enterAmount'.trns(),
                        label: 'addMoney.enterAmount'.trns(),
                        controller: controller.amountController,
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          final method = controller.selectedMethod.value;

                          if (v == null || v.trim().isEmpty) {
                            return 'addMoney.amountRequire'.trns();
                          }

                          final val = double.tryParse(v.trim());
                          if (val == null) {
                            return 'addMoney.enterValidNumber'.trns();
                          }

                          if (method == null) return null;

                          final min = double.tryParse(
                            method.minimumDeposit?.toString() ?? '',
                          );
                          final max = double.tryParse(
                            method.maximumDeposit?.toString() ?? '',
                          );

                          if (min != null && val < min) {
                            return '${'addMoney.minimum'.trns()} $min ${method.currency ?? ''}';
                          }

                          if (max != null && val > max) {
                            return '${'addMoney.maximum'.trns()} $max ${method.currency ?? ''}';
                          }

                          return null;
                        },
                      ),
                      SizedBox(height: 20.h),
                      if (controller.selectedMethod.value != null &&
                          controller.selectedMethod.value?.fieldOptions != null)
                        Column(
                          children: controller
                              .selectedMethod
                              .value!
                              .fieldOptions!
                              .map(
                                (customField) => Column(
                                  children: [
                                    AddMoneyCustomField(
                                      opt: customField,
                                      ctrl: controller,
                                    ),
                                    SizedBox(height: 20.h),
                                  ],
                                ),
                              )
                              .toList(),
                        ),
                      SizedBox(height: 20.h),
                      AppButton(
                        text: "addMoney.next".trns(),
                        onPressed: controller.proceedToReview,
                      ),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
