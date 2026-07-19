import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/extension/string_extension.dart';

import '../../../common/widgets/auth_text_field/auth_text_field.dart';
import '../../../common/widgets/document_picker/document_picker.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/validators/form_validation.dart';
import '../controller/add_money_controller.dart';
import '../model/add_money_method_response_model.dart';

class AddMoneyCustomField extends StatelessWidget {
  final FieldOption opt;
  final AddMoneyController ctrl;

  const AddMoneyCustomField({super.key, required this.opt, required this.ctrl});

  @override
  Widget build(BuildContext context) {
    final isRequired = opt.validation == 'required';
    final name = opt.name?.toReadableText();
    final type = opt.type;
    final fieldController =
        ctrl.dynamicTextControllers[opt.name] ?? TextEditingController();

    if (type == 'text') {
      return AuthTextField(
        label: name ?? '',
        hintText: '${'addMoney.custom.nameHint'.trns()} $name',
        controller: fieldController,
        contentHorizontalPadding: 16.w,
        showIcon: false,
        isRequired: isRequired,
        validator: (value) {
          if (isRequired) {
            return FormValidation.validateCustomField(value, name ?? '');
          }
          return null;
        },
      );
    } else if (type == 'textarea') {
      return AuthTextField(
        label: name ?? '',
        hintText: '${'addMoney.custom.textAreaHint'.trns()} $name',
        controller: fieldController,
        contentHorizontalPadding: 16.w,
        showIcon: false,
        isRequired: isRequired,
        maxLines: 3,
        validator: (value) {
          if (isRequired) {
            return FormValidation.validateCustomField(value, name ?? '');
          }
          return null;
        },
      );
    } else if (type == 'file') {
      return Obx(() {
        final pickedFile = ctrl.dynamicPickedFiles[name];
        final errorText = ctrl.dynamicFileErrors[name];
        return FilePickerField(
          label: name ?? '',
          topLabel: name ?? '',
          isRequired: isRequired,
          onFilePicked: () => ctrl.pickFile(name!),
          selectedFile: pickedFile,
          errorText: errorText,
        );
      });
    }
    return const SizedBox.shrink();
  }
}
