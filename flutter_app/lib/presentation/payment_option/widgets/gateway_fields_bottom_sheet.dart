import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common/widgets/common_button/app_button.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../../add_money/model/add_money_method_response_model.dart';
import '../controller/payment_option_controller.dart';
import 'gateway_dynamic_field.dart';

class GatewayFieldsBottomSheet extends GetView<PaymentOptionsController> {
  final AddMoneyMethod method;

  const GatewayFieldsBottomSheet({super.key, required this.method});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.only(
          left: 18.w,
          right: 18.w,
          top: 12.h,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24.h,
        ),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        ),
        child: Form(
          key: controller.gatewayFieldFormKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  height: 5.h,
                  width: 52.w,
                  decoration: BoxDecoration(
                    color: AppColors.disableColor,
                    borderRadius: BorderRadius.circular(999.r),
                  ),
                ),
              ),
              SizedBox(height: 18.h),
              Text(
                method.name ?? 'paymentOptions.gatewayDetails'.trns(),
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 6.h),
              Text(
                'paymentOptions.gatewayDesc'.trns(),
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.profileTextColor,
                ),
              ),
              SizedBox(height: 20.h),
              ConstrainedBox(
                constraints: BoxConstraints(maxHeight: 360.h),
                child: SingleChildScrollView(
                  child: Column(
                    children: (method.fieldOptions ?? [])
                        .map(
                          (option) => Padding(
                            padding: EdgeInsets.only(bottom: 16.h),
                            child: GatewayDynamicField(option: option),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              Obx(
                () => AppButton(
                  text: 'paymentOptions.submit'.trns(),
                  isLoading: controller.isSavingGatewayFields.value,
                  onPressed: controller.submitGatewayFields,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
