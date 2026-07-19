import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

import '../../../backend/secure_api_controller.dart';
import '../../../common/controller/country_list_controller/country_list_controller.dart';
import '../../../common/controller/registration_field_controller/registration_field_controller.dart';
import '../../../common/controller/user_controller/user_controller.dart';
import '../../../common/model/country_model.dart';
import '../../../common/model/user_response_model.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/snackbar/snackbar_helper.dart' show ToastService;

class ProfileSettingsController extends GetxController {
  final SecureApiController secureApiController;
  final CountryListController countryListController;
  final RegisterFieldsController registerFieldController;
  final UserController userController;

  ProfileSettingsController({
    required this.secureApiController,
    required this.countryListController,
    required this.registerFieldController,
    required this.userController,
  });

  RxBool isLoading = false.obs;
  RxBool isSubmitting = false.obs;

  bool _isPickingImage = false;

  Rxn<User> user = Rxn<User>();

  // Form key
  final formKey = GlobalKey<FormState>();

  // ----- Text controllers for fields -----
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController usernameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController countryController;
  late TextEditingController cityController;
  late TextEditingController addressController;
  late TextEditingController genderController;
  late TextEditingController dobController;

  RxString avatarUrl = "".obs;
  final ImagePicker picker = ImagePicker();
  Rx<File?> pickedImage = Rx<File?>(null);
  RxString countryCode = "".obs;
  RxString countryNameCode = "".obs;
  RxList<Country> countryList = <Country>[].obs;

  @override
  void onInit() {
    super.onInit();
    _initControllers();
    loadUser();
    registerFieldController.loadRegisterFields();
  }

  void _initControllers() {
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    usernameController = TextEditingController();
    emailController = TextEditingController();
    phoneController = TextEditingController();
    countryController = TextEditingController();
    cityController = TextEditingController();
    addressController = TextEditingController();
    genderController = TextEditingController();
    dobController = TextEditingController();
  }

  Future<void> pickImage() async {
    if (_isPickingImage) return;

    try {
      _isPickingImage = true;
      final XFile? picked = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
      );

      if (picked == null) return;
      pickedImage.value = File(picked.path);
    } finally {
      _isPickingImage = false;
    }
  }

  Future<void> loadUser() async {
    isLoading.value = true;

    try {
      await userController.loadUser(forceRefresh: true);
      user.value = userController.user.value;

      final userData = user.value;
      if (userData != null) {
        firstNameController.text = userData.firstName ?? "";
        lastNameController.text = userData.lastName ?? "";
        usernameController.text = userData.username ?? "";
        emailController.text = userData.email ?? "";
        phoneController.text = userData.phone ?? "";
        countryController.text = userData.country ?? "";
        cityController.text = userData.city ?? "";
        addressController.text = userData.address ?? "";
        genderController.text = (userData.gender == "")
            ? "profile_settings.genderDefaultMale".trns()
            : userData.gender ?? "profile_settings.genderDefaultMale".trns();
        dobController.text = userData.dateOfBirth ?? "";
        avatarUrl.value = userData.avatar ?? "";
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(' the error is $e');
      }
    } finally {
      isLoading.value = false;
    }
  }

  // Example save method
  Future<void> saveChanges() async {
    if (!formKey.currentState!.validate()) return;

    isSubmitting.value = true;
    await secureApiController.ensureInitialized();

    try {
      final payload = <String, dynamic>{
        "first_name": firstNameController.text.trim(),
        "last_name": lastNameController.text.trim(),
        "username": usernameController.text.trim(),
        "email": emailController.text.trim(),
        "phone": phoneController.text.trim(),
        "city": cityController.text.trim(),
        "address": addressController.text.trim(),
        "gender": genderController.text.trim(),
        "date_of_birth": dobController.text.trim(),
      };
      if (kDebugMode) {
        debugPrint(' the payload is $payload');
      }

      if (pickedImage.value != null) {
        payload['avatar'] = await MultipartFile.fromFile(
          pickedImage.value!.path,
          filename: pickedImage.value!.path.split('/').last,
        );
      }

      final formData = FormData.fromMap(payload);

      final response = await secureApiController.api!.updateUserSetting(
        formData,
      );

      if (response.status == true) {
        ToastService.showSuccess(
          response.message ?? "profile_settings.profileUpdateSuccess".trns(),
        );
        userController.clearUserState();
        await loadUser();
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint("Save error: $e");
      }
    } finally {
      isSubmitting.value = false;
    }
  }

  @override
  void onClose() {
    // Dispose controllers
    firstNameController.dispose();
    lastNameController.dispose();
    usernameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    countryController.dispose();
    cityController.dispose();
    addressController.dispose();
    genderController.dispose();
    dobController.dispose();
    super.onClose();
  }
}
