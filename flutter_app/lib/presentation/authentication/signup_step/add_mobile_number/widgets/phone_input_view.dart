import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../../../../common/widgets/auth_text_field/auth_text_field.dart';
import '../controller/add_mobile_number_controller.dart';

class PhoneInputView extends GetView<AddMobileNumberController> {
  const PhoneInputView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('phone'),
      children: [
        Row(
          children: [
            Expanded(
              flex: 2,
              child: AuthTextField(
                hintText: "",
                label: "signUp.number".trns(),
                textAlign: TextAlign.center,
                contentHorizontalPadding: 10.w,
                keyboardType: TextInputType.number,
                readOnly: true,
                controller: controller.countryCodeController,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 7,
              child: AuthTextField(
                hintText: "signUp.enterNumber".trns(),
                keyboardType: TextInputType.number,
                controller: controller.phoneController,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
