import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../controller/payment_option_controller.dart';
import 'payment_radio_tile.dart';

class PaymentMethodTile extends GetView<PaymentOptionsController> {
  const PaymentMethodTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Padding(
        padding: EdgeInsets.all(18.0.r),
        child: GestureDetector(
          onTap: controller.selectWallet,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'paymentOptions.paymentMethod'.trns(),
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 10.h),
              RadioGroup<String>(
                groupValue: controller.selectedMethod.value,
                onChanged: (value) {
                  if (value == 'wallet') {
                    controller.selectWallet();
                  }
                },
                child: PaymentRadioTile(
                  value: 'wallet',
                  title: 'paymentOptions.mainWallet'.trns(),
                  subtitle: '\$${controller.walletBalance}',
                  isSelect: controller.isWalletSelected,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
