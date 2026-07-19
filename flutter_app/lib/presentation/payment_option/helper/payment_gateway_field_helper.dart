import 'dart:io';

import 'package:flutter/material.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../add_money/model/add_money_method_response_model.dart';

class PaymentGatewayFieldHelper {
  final Map<String, TextEditingController> dynamicTextControllers;
  final Map<String, File> dynamicPickedFiles;
  final Map<String, String?> dynamicFileErrors;

  PaymentGatewayFieldHelper({
    required this.dynamicTextControllers,
    required this.dynamicPickedFiles,
    required this.dynamicFileErrors,
  });

  void initializeDynamicFields(AddMoneyMethod method) {
    resetDynamicFields();

    for (final option in method.fieldOptions ?? []) {
      final fieldName = option.name ?? '';
      if (fieldName.isEmpty) continue;

      if (option.type == 'text' || option.type == 'textarea') {
        dynamicTextControllers[fieldName] = TextEditingController();
      }
    }
  }

  void resetDynamicFields() {
    disposeDynamicControllers();
    dynamicPickedFiles.clear();
    dynamicFileErrors.clear();
  }

  void disposeDynamicControllers() {
    for (final controller in dynamicTextControllers.values) {
      controller.dispose();
    }
    dynamicTextControllers.clear();
  }

  bool validateRequiredFiles(AddMoneyMethod? method) {
    bool hasErrors = false;

    for (final option in method?.fieldOptions ?? []) {
      final fieldName = option.name ?? '';
      if (fieldName.isEmpty) continue;

      if (option.type == 'file' && option.validation == 'required') {
        if (!dynamicPickedFiles.containsKey(fieldName)) {
          dynamicFileErrors[fieldName] =
              '$fieldName ${'kycVerification.isRequired'.trns()}';
          hasErrors = true;
        } else {
          dynamicFileErrors[fieldName] = null;
        }
      }
    }

    return !hasErrors;
  }

  Map<String, dynamic> buildSelectedGatewayPayload() {
    final payload = <String, dynamic>{};

    for (final entry in dynamicTextControllers.entries) {
      payload[entry.key] = entry.value.text.trim();
    }

    for (final entry in dynamicPickedFiles.entries) {
      payload[entry.key] = entry.value;
    }

    return payload;
  }
}
