import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/payment_option_controller.dart';
import 'payment_option_section.dart';
import 'shipping_address_form.dart';

class StepContent extends GetView<PaymentOptionsController> {
  const StepContent( {super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: controller.selectedStep.value == 0
            ? const ShippingAddressForm()
            : const  PaymentOptionSection(),
      ),
    );
  }
}
