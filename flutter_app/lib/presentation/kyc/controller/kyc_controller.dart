import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

import '../../../app/routes/routes.dart';
import '../../../backend/secure_api_controller.dart';
import '../../../common/controller/user_controller/user_controller.dart';
import '../../../utils/snackbar/snackbar_helper.dart';
import '../../home/controller/home_controller.dart';
import '../model/kyc_response_model.dart';

class KycController extends GetxController {
  SecureApiController secureApiController;
  final UserController userController;

  KycController({
    required this.secureApiController,
    required this.userController,
  });

  final formKey = GlobalKey<FormState>();
  HomeController homeController = Get.find();

  final RxMap<String, TextEditingController> dynamicTextControllers =
      <String, TextEditingController>{}.obs;
  final RxMap<String, File> pickedFiles = <String, File>{}.obs;
  final RxMap<String, File> pickImage = <String, File>{}.obs;
  final RxNum kycValidation = RxNum(0);
  final RxInt currentStep = 0.obs;
  final PageController pageController = PageController();

  RxBool isLoading = false.obs;
  RxBool isSubmitting = false.obs;
  RxList<Kyc> kycList = <Kyc>[].obs;
  Rxn<Kyc> selectedKyc = Rxn<Kyc>();

  @override
  void onInit() {
    super.onInit();
    initializePage();
  }

  Future<void> initializePage() async {
    isLoading.value = true;
    try {
      await loadUser();
      await loadKyc();
    } catch (e) {
      if (kDebugMode) {
        debugPrint(' the error is $e');
      }
    } finally {
      isLoading.value = false;
    }
  }

  bool isLastStep() {
    final total = selectedKyc.value?.fields?.length ?? 0;
    return currentStep.value == total - 1;
  }

  void nextStep() {
    if (!isLastStep()) {
      currentStep.value++;
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void previousStep() {
    if (currentStep.value > 0) {
      currentStep.value--;
      pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Get.back();
      reset();
    }
  }

  Future<void> loadKyc() async {
    await secureApiController.ensureInitialized();
    if (kycValidation.value == 1) return;
    try {
      final response = await secureApiController.api!.getKyc();
      if (response.status == true) {
        kycList.value = response.data ?? [];
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(' the error is $e');
      }
    }
  }

  Future<void> loadUser() async {
    try {
      await userController.loadUser(forceRefresh: true);
      kycValidation.value = userController.user.value?.kyc ?? 0;
    } catch (e) {
      if (kDebugMode) {
        debugPrint(' the error is $e');
      }
    }
  }

  TextEditingController getTextController(String fieldName) {
    return dynamicTextControllers.putIfAbsent(
      fieldName,
      () => TextEditingController(),
    );
  }

  Future<void> pickFile(String fieldName) async {
    final result = await FilePicker.platform.pickFiles();
    if (result != null && result.files.single.path != null) {
      pickedFiles[fieldName] = File(result.files.single.path!);
    }
  }

  Future<void> pickImageFromCamera(String fieldName) async {
    final result = await ImagePicker().pickImage(source: ImageSource.camera);
    if (result != null) {
      pickImage[fieldName] = File(result.path);
    }
  }

  Future<Map<String, dynamic>> _createKycPayload() async {
    final payload = <String, dynamic>{'kyc_id': selectedKyc.value?.id};
    dynamicTextControllers.forEach((key, controller) {
      payload['fields[$key]'] = controller.text;
    });

    for (var entry in pickImage.entries) {
      payload['fields[${entry.key}]'] = await MultipartFile.fromFile(
        entry.value.path,
        filename: entry.value.path.split('/').last,
      );
    }

    for (var entry in pickedFiles.entries) {
      payload['fields[${entry.key}]'] = await MultipartFile.fromFile(
        entry.value.path,
        filename: entry.value.path.split('/').last,
      );
    }
    return payload;
  }

  void reset() {
    dynamicTextControllers.forEach((key, controller) {
      controller.clear();
    });
    pickedFiles.clear();
    pickImage.clear();
  }

  Future<void> submitKyc() async {
    isSubmitting.value = true;
    await secureApiController.ensureInitialized();
    try {
      final payload = await _createKycPayload();
      if (kDebugMode) {
        debugPrint(' the payload is  $payload');
      }
      final formData = FormData.fromMap(payload);
      final response = await secureApiController.api!.submitKyc(formData);
      if (response.status == true) {
        await homeController.refreshData();
        await loadKyc();
        await initializePage().then((value) => Get.back());
        reset();
        currentStep.value = 0;
        ToastService.showSuccess(response.message ?? '');
      }
    } catch (_) {
    } finally {
      isSubmitting.value = false;
    }
  }

  void selectKyc(Kyc kyc) {
    selectedKyc.value = kyc;
  }

  void gotoKycHistory() {
    Get.toNamed(BaseRoute.kycHistory);
  }
}
