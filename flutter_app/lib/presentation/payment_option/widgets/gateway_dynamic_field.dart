import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/extension/string_extension.dart';

import '../../../common/widgets/auth_text_field/auth_text_field.dart';
import '../../../common/widgets/document_picker/document_picker.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/validators/form_validation.dart';
import '../../add_money/model/add_money_method_response_model.dart';
import '../controller/payment_option_controller.dart';

class GatewayDynamicField extends GetView<PaymentOptionsController> {
  final FieldOption option;

  const GatewayDynamicField({super.key, required this.option});

  @override
  Widget build(BuildContext context) {
    final fieldName = option.name ?? '';
    if (fieldName.isEmpty) {
      return const SizedBox.shrink();
    }

    final isRequired = option.validation == 'required';
    final readableName = fieldName.toReadableText();
    final fieldController =
        controller.dynamicTextControllers[fieldName] ?? TextEditingController();

    if (option.type == 'text') {
      return AuthTextField(
        label: readableName,
        hintText: '${"paymentOptions.enter".trns()} $readableName',
        controller: fieldController,
        showIcon: false,
        contentHorizontalPadding: 16.w,
        isRequired: isRequired,
        validator: (value) {
          if (!isRequired) return null;
          return FormValidation.validateCustomField(value, readableName);
        },
      );
    }

    if (option.type == 'textarea') {
      return AuthTextField(
        label: readableName,
        hintText: '${"paymentOptions.write".trns()} $readableName',
        controller: fieldController,
        showIcon: false,
        contentHorizontalPadding: 16.w,
        isRequired: isRequired,
        maxLines: 3,
        validator: (value) {
          if (!isRequired) return null;
          return FormValidation.validateCustomField(value, readableName);
        },
      );
    }

    if (option.type == 'file') {
      return Obx(() {
        return FilePickerField(
          label: readableName,
          topLabel: readableName,
          isRequired: isRequired,
          selectedFile: controller.dynamicPickedFiles[fieldName],
          errorText: controller.dynamicFileErrors[fieldName],
          onFilePicked: () => controller.pickGatewayFile(fieldName),
        );
      });
    }

    return const SizedBox.shrink();
  }
}
