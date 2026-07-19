import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/presentation/address_book/controller/address_book_controller.dart';

import '../../../common/widgets/auth_text_field/auth_text_field.dart';
import '../../../common/widgets/common_button/app_button.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/validators/form_validation.dart';

class AddNewAddressScreen extends StatelessWidget {
  const AddNewAddressScreen({super.key, required this.controller});

  final AddressController controller;

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Column(
        children: [
          Obx(
            () => CommonHeader(
              title: controller.isEditMode.value
                  ? "addressBook.editAddress".trns()
                  : "addressBook.addAddress".trns(),
            ),
          ),
          SizedBox(height: 20.h),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(18.0.w),
              child: Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AuthTextField(
                      label: "addressBook.fullName".trns(),
                      hintText: "addressBook.fullName".trns(),
                      controller: controller.fullNameController,
                      validator: FormValidation.validateName,
                    ),
                    SizedBox(height: 20.h),
                    AuthTextField(
                      label: "addressBook.phone".trns(),
                      hintText: "addressBook.phone".trns(),
                      controller: controller.phoneController,
                      keyboardType: TextInputType.phone,
                      validator: (value) => FormValidation.validatePhone(value),
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      children: [
                        Expanded(
                          child: AuthTextField(
                            label: "addressBook.state".trns(),
                            hintText: "addressBook.state".trns(),
                            controller: controller.stateController,
                            validator: _requiredValidator,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: AuthTextField(
                            label: "addressBook.city".trns(),
                            hintText: "addressBook.city".trns(),
                            controller: controller.cityController,
                            validator: _requiredValidator,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    AuthTextField(
                      label: "addressBook.address".trns(),
                      hintText: "addressBook.address".trns(),
                      controller: controller.addressController,
                      maxLines: 3,
                      validator: _requiredValidator,
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      "addressBook.addressCategory".trns(),
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Obx(() {
                      return Row(
                        children: [
                          _radio(
                            "addressBook.home".trns(),
                            controller.selectedType.value == AddressType.home,
                            () => controller.selectedType.value =
                                AddressType.home,
                          ),

                          SizedBox(width: 20.w),

                          _radio(
                            "addressBook.office".trns(),
                            controller.selectedType.value == AddressType.office,
                            () => controller.selectedType.value =
                                AddressType.office,
                          ),
                        ],
                      );
                    }),
                    SizedBox(height: 40.h),
                    Obx(
                      () => AppButton(
                        text: controller.isEditMode.value
                            ? "addressBook.update".trns()
                            : "addressBook.save".trns(),
                        isLoading: controller.isSaving.value,
                        onPressed: controller.saveAddress,
                      ),
                    ),
                    SizedBox(height: 30.h),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _radio(String title, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Icon(selected ? Icons.radio_button_checked : Icons.radio_button_off),
          SizedBox(width: 6.w),
          Text(
            title,
            style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'addressBook.requiredField'.trns();
    }
    return null;
  }
}
