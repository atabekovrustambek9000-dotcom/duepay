import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;
import 'package:dio/dio.dart';
import 'package:xanzu/common/widgets/extension/string_extension.dart';
import 'package:xanzu/common/widgets/success_page/common_success_page.dart';

import '../../../backend/secure_api_controller.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../common/widgets/webview_screen/webview_screen.dart';
import '../../../utils/snackbar/snackbar_helper.dart';
import '../model/add_money_method_response_model.dart';
import '../model/add_money_response_model.dart';
import '../widgets/addmoney_review_details.dart';

class AddMoneyController extends GetxController {
  final SecureApiController secureApiController;
  AddMoneyController({required this.secureApiController});

  RxBool isSubmitting = false.obs;
  RxBool isLoadingMethods = false.obs;
  RxList<AddMoneyMethod> allMoneyMethods = <AddMoneyMethod>[].obs;
  Rxn<AddMoneyMethod> selectedMethod = Rxn<AddMoneyMethod>();

  // region -- FORM FIELDS --
  final formKey = GlobalKey<FormState>();
  final amountController = TextEditingController();
  final Map<String, TextEditingController> dynamicTextControllers = {};
  RxMap<String, File> dynamicPickedFiles = <String, File>{}.obs;

  // region -- UI STATE --
  RxString chargeText = ''.obs;
  RxString currency = ''.obs;
  RxDouble totalAmount = 0.0.obs;
  RxDouble charge = 0.0.obs;
  RxBool hasPaymentMethodError = false.obs;
  RxMap<String, String?> dynamicFileErrors = <String, String?>{}.obs;

  @override
  void onInit() {
    super.onInit();
    fetchDepositMethods();
  }

  @override
  void onClose() {
    amountController.dispose();
    dynamicTextControllers.forEach((key, controller) => controller.dispose());
    super.onClose();
  }

  // region -- SECURE API --
  Future<void> fetchDepositMethods() async {
    isLoadingMethods.value = true;
    await secureApiController.ensureInitialized();
    try {
      final response = await secureApiController.api!.getAddMoneyMethod();
      if (response.status == true && response.data != null) {
        allMoneyMethods.assignAll(response.data!);
        //  _updateCalculations();
      } else {
        allMoneyMethods.clear();
        selectedMethod.value = null;
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint("the error is $e");
      }
    } finally {
      isLoadingMethods.value = false;
    }
  }

  void selectAddMoneyMethod(AddMoneyMethod method) {
    selectedMethod.value = method;
    hasPaymentMethodError.value = false;
    _resetAndInitializeDynamicFields(method);
    _updateCalculations();
  }

  Future<void> pickFile(String fieldName) async {
    final result = await FilePicker.platform.pickFiles(withData: false);
    if (result != null && result.files.single.path != null) {
      dynamicPickedFiles[fieldName] = File(result.files.single.path!);
      dynamicFileErrors[fieldName] = null;
    }
  }

  void _resetAndInitializeDynamicFields(AddMoneyMethod method) {
    // Dispose old controllers
    dynamicTextControllers.forEach((_, controller) => controller.dispose());
    dynamicTextControllers.clear();
    dynamicPickedFiles.clear();
    dynamicFileErrors.clear();

    for (final option in method.fieldOptions ?? []) {
      if (option.type == 'text' || option.type == 'textarea') {
        dynamicTextControllers[option.name] = TextEditingController();
      }
    }
  }

  void _updateCalculations() {
    final method = selectedMethod.value;
    if (method == null) {
      _resetCalculations();
      return;
    }

    final amount = double.tryParse(amountController.text.trim()) ?? 0.0;
    _updateChargeAndLimits(method);
    _updateTotals(method, amount);
  }

  void _resetCalculations() {
    chargeText.value = '';
    currency.value = '';
    totalAmount.value = 0.0;
    charge.value = 0.0;
  }

  void _updateChargeAndLimits(AddMoneyMethod method) {
    final chargeValue = method.charge ?? 0;
    chargeText.value = method.chargeType == 'percentage'
        ? '${"addMoney.review.charge".trns()} $chargeValue%'
        : '${"addMoney.review.charge".trns()} $chargeValue ${method.currency}';

    currency.value = method.currency ?? '';
  }

  void _updateTotals(AddMoneyMethod method, double amount) {
    if (amount <= 0) {
      totalAmount.value = 0.0;
      charge.value = 0.0;
      return;
    }

    if (method.chargeType == 'percentage') {
      final chargePercent = method.charge?.toString().toDoubleSafe() ?? 0.0;
      charge.value = (chargePercent / 100) * amount;
    } else {
      charge.value = method.charge.toString().toDoubleSafe() ?? 0.0;
    }

    totalAmount.value = amount + charge.value;
  }

  void proceedToReview() {
    if (!_validateForm()) return;

    _updateCalculations();
    Get.to(() => AddMoneyReviewDetails(controller: this));
  }

  bool _validateForm() {
    final isMethodValid = _validateMethodSelection();
    final areFilesValid = _validateRequiredFiles();
    final isFormKeyValid = formKey.currentState?.validate() ?? false;
    return isMethodValid && areFilesValid && isFormKeyValid;
  }

  bool _validateMethodSelection() {
    hasPaymentMethodError.value = selectedMethod.value == null;
    return !hasPaymentMethodError.value;
  }

  bool _validateRequiredFiles() {
    bool hasErrors = false;
    for (final option in selectedMethod.value?.fieldOptions ?? []) {
      if (option.type == 'file' && option.validation == 'required') {
        if (!dynamicPickedFiles.containsKey(option.name)) {
          dynamicFileErrors[option.name!] =
              '${"signUp.signUpController.dynamicFileError".trns()} ${option.name!}';
          hasErrors = true;
        } else {
          dynamicFileErrors[option.name!] = null;
        }
      }
    }
    return !hasErrors;
  }

  /// submit add money

  Future<FormData> _createDepositPayload() async {
    final formData = FormData();
    final method = selectedMethod.value!;

    formData.fields.addAll([
      MapEntry('gateway', method.id.toString()),
      MapEntry('amount', amountController.text.trim()),
    ]);

    for (final option in method.fieldOptions ?? []) {
      if (option.type == 'text' || option.type == 'textarea') {
        final value = dynamicTextControllers[option.name]?.text ?? '';
        formData.fields.add(MapEntry('customFields[${option.id}]', value));
      } else if (option.type == 'file') {
        final file = dynamicPickedFiles[option.name];
        if (file != null) {
          formData.files.add(
            MapEntry(
              'customFields[${option.id}]',
              await MultipartFile.fromFile(
                file.path,
                filename: file.path.split('/').last,
              ),
            ),
          );
        }
      }
    }


    return formData;
  }

  Future<void> submitAddMoney() async {
    isSubmitting.value = true;
    await secureApiController.ensureInitialized();
    try {
      final payload = await _createDepositPayload();

      final response = await secureApiController.api?.submitAddMoney(
        request: payload,
      );

      if (response?.status == true) {
        _handleSuccessfulDeposit(response);
      } else {
        ToastService.showError(response?.message ?? '');
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      isSubmitting.value = false;
    }
  }

  void _handleSuccessfulDeposit(AddMoneyResponseModel? addMoneyData) async {
    if (addMoneyData?.data?.gateway?.isRedirect == true &&
        addMoneyData?.data?.gateway?.redirectUrl != null) {
      final result = await Get.to<Map<String, dynamic>>(
        () => WebViewScreen(
          paymentUrl: addMoneyData?.data?.gateway?.redirectUrl ?? '',
        ),
      );

      if (result != null && result['status'] == true) {
        _navigateToSuccessScreen(
          AddMoneyResponseModel.fromJson(result['data']),
        );
      }
    } else {
      _navigateToSuccessScreen(addMoneyData);
    }
  }

  void _navigateToSuccessScreen(AddMoneyResponseModel? addMoney) {
    Get.to(
      () => CommonSuccessPage(
        title: addMoney!.data?.transaction?.status == "pending"
            ? 'addMoney.success.pendingTitle'.trns()
            : 'addMoney.success.successTitle'.trns(),
        subTitle: addMoney.data?.transaction?.status == "pending"
            ? 'addMoney.success.pendingSubtitle'.trns()
            : 'addMoney.success.successSubtitle'.trns(),
        status: addMoney.data?.transaction?.status ?? '',
      ),
    );
  }
}
