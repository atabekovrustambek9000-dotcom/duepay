import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/model/country_model.dart';
import 'package:xanzu/common/widgets/auth_text_field/auth_text_field.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/common/widgets/selector_field/selector_field.dart';

import '../../../app/routes/routes.dart';
import '../../../common/widgets/dob_picker/dob_picker.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/validators/form_validation.dart';
import '../controller/virtual_card_controller.dart';

class ApplyCardFieldListSection extends StatelessWidget {
  const ApplyCardFieldListSection({super.key, required this.controller});

  final VirtualCardController controller;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) {
          return;
        }
        controller.backToHome.value
            ? Get.offAllNamed(BaseRoute.dashboard)
            : Get.back();
      },
      child: CommonPage(
        child: Column(
          children: [
            CommonHeader(
              title: "virtualCard.applyNow".trns(),
              backToDashboard: controller.backToHome.value,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(22.w),
                child: Form(
                  key: controller.formKey,
                  child: Column(
                    children: [
                      AuthTextField(
                        hintText: "profile_settings.firstNameLabel".trns(),
                        label: "profile_settings.firstNameHint".trns(),
                        isRequired: true,
                        validator: (value) =>
                            FormValidation.validateFirstName(value),
                        controller: controller.firstNameController,
                      ),
                      SizedBox(height: 20.h),
                      AuthTextField(
                        hintText: "profile_settings.lastNameLabel".trns(),
                        label: "profile_settings.lastNameHint".trns(),
                        validator: (value) =>
                            FormValidation.validateLastName(value),
                        isRequired: true,
                        controller: controller.lastNameController,
                      ),
                      SizedBox(height: 20.h),
                      AuthTextField(
                        hintText: "profile_settings.emailLabel".trns(),
                        label: "profile_settings.emailHint".trns(),
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) =>
                            FormValidation.validateEmail(value),
                        isRequired: true,
                        controller: controller.emailController,
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: AuthTextField(
                              hintText: "profile_settings.phoneLabel".trns(),
                              label: "profile_settings.phoneLabel".trns(),
                              readOnly: true,
                              textAlign: TextAlign.center,
                              controller: controller.countryCodeController,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            flex: 5,
                            child: AuthTextField(
                              hintText: "profile_settings.phoneLabel".trns(),
                              validator: (phone) =>
                                  FormValidation.validatePhone(phone),
                              keyboardType: TextInputType.phone,
                              isRequired: true,
                              controller: controller.phoneNumberController,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      CommonSelectorField<Country>(
                        hintText: "profile_settings.countryLabel".trns(),
                        bottomSheetTitle: "profile_settings.countryLabel"
                            .trns(),
                        label: "profile_settings.countryHint".trns(),
                        items: controller.countries,
                        selectedItem: controller.selectedCountry,
                        onItemSelected: controller.selectCountry,
                        itemLabelBuilder: (country) => country.name.toString(),
                        itemIdBuilder: (country) => country.name.toString(),
                        isLoading: controller.isLoading,
                      ),
                      SizedBox(height: 20.h),
                      DobPicker(
                        controller: controller.dobController,
                        icon: Icons.calendar_today_outlined,
                        hint: "profile_settings.dobHint".trns(),
                      ),
                      SizedBox(height: 20.h),
                      AuthTextField(
                        hintText: "profile_settings.cityLabel".trns(),
                        label: "profile_settings.cityHint".trns(),
                        validator: (value) =>
                            FormValidation.validateCustomField(
                              value,
                              "addressBook.city".trns(),
                            ),
                        isRequired: true,
                        controller: controller.cityController,
                      ),
                      SizedBox(height: 20.h),
                      AuthTextField(
                        hintText: "profile_settings.addressLabel".trns(),
                        label: "profile_settings.addressHint".trns(),
                        isRequired: true,
                        validator: (value) =>
                            FormValidation.validateCustomField(
                              value,
                              "addressBook.state".trns(),
                            ),
                        controller: controller.stateController,
                      ),
                      SizedBox(height: 20.h),
                      AuthTextField(
                        hintText: "profile_settings.billingAddressHint".trns(),
                        label: "profile_settings.billingAddressHint".trns(),
                        validator: (value) =>
                            FormValidation.validateCustomField(
                              value,
                              "addressBook.billingAddress".trns(),
                            ),
                        isRequired: true,
                        controller: controller.addressController,
                      ),
                      SizedBox(height: 20.h),
                      AuthTextField(
                        hintText: "profile_settings.postalLabel".trns(),
                        label: "profile_settings.postalHint".trns(),
                        isRequired: true,
                        validator: (value) =>
                            FormValidation.validateCustomField(
                              value,
                              "addressBook.postalCode".trns(),
                            ),
                        keyboardType: TextInputType.number,
                        controller: controller.postalCodeController,
                      ),
                      SizedBox(height: 40.h),
                      Obx(
                        () => AppButton(
                          text: "virtualCard.applyNow".trns(),
                          onPressed: controller.applyForCard,
                          isLoading: controller.isSubmittingApplication.value,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
