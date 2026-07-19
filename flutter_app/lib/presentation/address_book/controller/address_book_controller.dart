import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../../backend/secure_api_controller.dart';
import '../../../utils/snackbar/snackbar_helper.dart';
import '../model/address_model.dart';

enum AddressType { home, office }

class AddressController extends GetxController {
  final SecureApiController secureApiController;

  AddressController({required this.secureApiController});

  late TextEditingController fullNameController;
  late TextEditingController phoneController;
  late TextEditingController stateController;
  late TextEditingController cityController;
  late TextEditingController addressController;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final selectedType = AddressType.home.obs;
  final isEditMode = false.obs;
  final isLoading = false.obs;
  final isSaving = false.obs;
  final isDeleting = false.obs;
  final addresses = <AddressModel>[].obs;

  int? editingAddressId;
  bool _controllersDisposed = false;

  @override
  void onInit() {
    super.onInit();
    _initializeTextControllers();
    loadAddresses();
  }

  Future<void> loadAddresses() async {
    isLoading.value = true;
    await secureApiController.ensureInitialized();
    try {
      final response = await secureApiController.api?.getShippingAddress();
      final items = response?.data ?? const [];
      addresses.assignAll(
        items.map((item) => AddressModel.fromJson(item.toJson())).toList(),
      );
    } catch (e) {
      addresses.clear();
    } finally {
      isLoading.value = false;
    }
  }

  void initForEdit(AddressModel data) {
    _ensureTextControllers();
    isEditMode.value = true;
    editingAddressId = data.id;
    fullNameController.text = data.name;
    phoneController.text = data.phone;
    stateController.text = data.state;
    cityController.text = data.city;
    addressController.text = data.address;
    selectedType.value = data.type == 'office'
        ? AddressType.office
        : AddressType.home;
  }

  void resetForm() {
    _ensureTextControllers();
    isEditMode.value = false;
    editingAddressId = null;
    fullNameController.clear();
    phoneController.clear();
    stateController.clear();
    cityController.clear();
    addressController.clear();
    selectedType.value = AddressType.home;
  }

  Future<void> saveAddress() async {
    _ensureTextControllers();
    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }

    final request = AddressModel(
      id: editingAddressId,
      name: fullNameController.text.trim(),
      phone: phoneController.text.trim(),
      state: stateController.text.trim(),
      city: cityController.text.trim(),
      address: addressController.text.trim(),
      type: selectedType.value == AddressType.home ? 'home' : 'office',
    );

    isSaving.value = true;
    await secureApiController.ensureInitialized();
    try {
      if (isEditMode.value && editingAddressId != null) {
        final response = await secureApiController.api?.updateShippingAddress(
          id: editingAddressId!,
          request: request,
        );
        if (response?.status == true) {
          ToastService.showSuccess(response?.message ?? '');
          await loadAddresses();
          Get.back();
          resetForm();
          return;
        }
        ToastService.showError(response?.message ?? '');
      } else {
        final response = await secureApiController.api?.addShippingAddress(
          request: request,
        );
        if (response?.status == true) {
          ToastService.showSuccess(response?.message ?? '');
          await loadAddresses();
          Get.back();
          resetForm();
          return;
        }
        ToastService.showError(response?.message ?? '');
      }
    } catch (e) {
      ToastService.showError('addressBook.saveFailed'.trns());
    } finally {
      isSaving.value = false;
    }
  }

  Future<void> deleteAddress(AddressModel item) async {
    final addressId = item.id;
    if (addressId == null) {
      ToastService.showError('addressBook.addressNotFound'.trns());
      return;
    }

    isDeleting.value = true;
    await secureApiController.ensureInitialized();
    try {
      final response = await secureApiController.api?.deleteShippingAddress(
        id: addressId,
      );
      if (response?.status == true) {
        addresses.removeWhere((address) => address.id == addressId);
        ToastService.showSuccess(response?.message ?? '');
        Get.back();
        return;
      }

      ToastService.showError(response?.message ?? '');
    } catch (e) {
      ToastService.showError('addressBook.deleteFailed'.trns());
    } finally {
      isDeleting.value = false;
    }
  }

  @override
  void onClose() {
    fullNameController.dispose();
    phoneController.dispose();
    stateController.dispose();
    cityController.dispose();
    addressController.dispose();
    _controllersDisposed = true;
    super.onClose();
  }

  void _initializeTextControllers() {
    fullNameController = TextEditingController();
    phoneController = TextEditingController();
    stateController = TextEditingController();
    cityController = TextEditingController();
    addressController = TextEditingController();
    _controllersDisposed = false;
  }

  void _ensureTextControllers() {
    if (_controllersDisposed) {
      _initializeTextControllers();
    }
  }
}
