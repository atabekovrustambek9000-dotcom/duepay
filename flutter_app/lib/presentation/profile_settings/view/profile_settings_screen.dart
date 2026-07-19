// profile_settings_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/common/widgets/dob_picker/dob_picker.dart';

import '../../../common/widgets/auth_text_field/auth_text_field.dart';
import '../../../common/widgets/common_button/app_button.dart';
import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import '../../../utils/validators/form_validation.dart';
import '../controller/profile_settings_controller.dart';
import '../widgets/profile_settings_shimmer.dart';

class ProfileSettingsScreen extends GetView<ProfileSettingsController> {
  const ProfileSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fieldController = controller.registerFieldController;
    return CommonPage(
      child: Obx(() {
        return Form(
          key: controller.formKey,
          child: Column(
            children: [
              CommonHeader(
                title: "profile_settings.setting".trns(),
                scrollElevation: 0,
              ),
              if (controller.isLoading.value) ...[
                Expanded(
                  child: ProfileSettingsShimmer(
                    fieldController: fieldController,
                  ),
                ),
              ] else ...[
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Center(
                            child: Stack(
                              alignment: Alignment.bottomRight,
                              children: [
                                Obx(() {
                                  final url = controller.avatarUrl.value;
                                  final pickedImage =
                                      controller.pickedImage.value;

                                  ImageProvider imageProvider;
                                  if (pickedImage != null) {
                                    imageProvider = FileImage(pickedImage);
                                  } else if (url.isNotEmpty) {
                                    imageProvider = NetworkImage(url);
                                  } else {
                                    imageProvider = AssetImage(
                                      AppImages.demoUser,
                                    );
                                  }

                                  return Container(
                                    height: 122.h,
                                    width: 122.w,
                                    padding: EdgeInsets.all(15.w),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withAlpha(20),
                                      shape: BoxShape.circle,
                                    ),
                                    child: CircleAvatar(
                                      radius: 55.r,
                                      backgroundColor: AppColors.primary
                                          .withAlpha(20),
                                      backgroundImage: imageProvider,
                                    ),
                                  );
                                }),
                                GestureDetector(
                                  onTap: controller.pickImage,
                                  child: Container(
                                    width: 32.w,
                                    height: 32.w,
                                    decoration: BoxDecoration(
                                      color: AppColors.primary,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2,
                                      ),
                                    ),
                                    child: Icon(
                                      Icons.camera_alt_outlined,
                                      size: 16.w,
                                      color: AppColors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 24.h),
                          if (fieldController.showFirstName.value) ...[
                            AuthTextField(
                              label: "profile_settings.firstNameLabel".trns(),
                              hintText: "profile_settings.firstNameHint".trns(),
                              isRequired:
                                  fieldController.validateFirstName.value,
                              controller: controller.firstNameController,
                              keyboardType: TextInputType.name,
                              validator:
                                  (fieldController.validateFirstName.value)
                                  ? (value) =>
                                        FormValidation.validateFirstName(value)
                                  : null,
                            ),
                            SizedBox(height: 20.h),
                          ],
                          if (fieldController.showLastName.value) ...[
                            AuthTextField(
                              hintText: "profile_settings.lastNameLabel".trns(),
                              label: "profile_settings.lastNameHint".trns(),
                              isRequired:
                                  fieldController.validateLastName.value,
                              keyboardType: TextInputType.emailAddress,
                              controller: controller.lastNameController,
                              validator:
                                  (fieldController.validateLastName.value)
                                  ? (value) =>
                                        FormValidation.validateLastName(value)
                                  : null,
                            ),
                            SizedBox(height: 20.h),
                          ],
                          if (fieldController.showUsername.value) ...[
                            AuthTextField(
                              hintText: "profile_settings.usernameLabel".trns(),
                              label: "profile_settings.usernameHint".trns(),
                              isRequired:
                                  fieldController.validateUsername.value,
                              keyboardType: TextInputType.emailAddress,
                              controller: controller.usernameController,
                              validator:
                                  (fieldController.validateUsername.value)
                                  ? (value) =>
                                        FormValidation.validateUsername(value)
                                  : null,
                            ),
                            SizedBox(height: 20.h),
                          ],
                          if (fieldController.showGender.value) ...[
                            _buildDropdownField(
                              controller: controller.genderController,
                              items: [
                                "profile_settings.genderMale".trns(),
                                "profile_settings.genderFemale".trns(),
                                "profile_settings.genderOther".trns(),
                              ],
                              isRequired: fieldController.validateGender.value,
                              icon: Icons.arrow_drop_down,
                              hint: "profile_settings.selectGenderHint".trns(),
                            ),
                            SizedBox(height: 20.h),
                          ],
                          DobPicker(
                            controller: controller.dobController,
                            icon: Icons.calendar_today_outlined,
                            hint: "profile_settings.dobHint".trns(),
                          ),
                          SizedBox(height: 20.h),
                          AuthTextField(
                            label: "profile_settings.emailLabel".trns(),
                            hintText: "profile_settings.emailHint".trns(),
                            controller: controller.emailController,
                            icon: Icons.alternate_email_outlined,
                            keyboardType: TextInputType.emailAddress,
                            readOnly: true,
                          ),
                          SizedBox(height: 20.h),
                          AuthTextField(
                            label: "profile_settings.phoneLabel".trns(),
                            hintText: "profile_settings.phoneHint".trns(),
                            controller: controller.phoneController,
                            icon: Icons.phone_outlined,
                            keyboardType: TextInputType.number,
                            readOnly: true,
                          ),
                          SizedBox(height: 20.h),
                          AuthTextField(
                            label: "profile_settings.countryLabel".trns(),
                            hintText: "profile_settings.countryHint".trns(),
                            controller: controller.countryController,
                            icon: Icons.location_city_outlined,
                            keyboardType: TextInputType.text,
                            readOnly: true,
                          ),
                          SizedBox(height: 20.h),
                          AuthTextField(
                            label: "profile_settings.cityLabel".trns(),
                            hintText: "profile_settings.cityHint".trns(),
                            keyboardType: TextInputType.streetAddress,
                            isRequired: false,
                            controller: controller.cityController,
                            icon: Icons.map_outlined,
                          ),
                          SizedBox(height: 20.h),
                          AuthTextField(
                            label: "profile_settings.addressLabel".trns(),
                            hintText: "profile_settings.addressHint".trns(),
                            keyboardType: TextInputType.streetAddress,
                            isRequired: false,
                            controller: controller.addressController,
                            icon: Icons.map_outlined,
                          ),
                          SizedBox(height: 40.h),
                          SizedBox(
                            height: 52.h,
                            child: Obx(() {
                              return AppButton(
                                text: "profile_settings.updateButton".trns(),
                                isLoading: controller.isSubmitting.value,
                                onPressed: () => controller.saveChanges(),
                              );
                            }),
                          ),

                          SizedBox(height: 30.h),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      }),
    );
  }

  Widget _buildDropdownField({
    required TextEditingController controller,
    required List<String> items,
    bool isRequired = false,
    IconData? icon,
    String? hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            text: "profile_settings.genderLabel".trns(),
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12.sp,
              color: AppColors.textPrimary,
            ),
            children: [
              if (isRequired)
                const TextSpan(
                  text: "*",
                  style: TextStyle(color: AppColors.error),
                ),
            ],
          ),
        ),
        SizedBox(height: 10.h),
        StatefulBuilder(
          builder: (context, setState) {
            return GestureDetector(
              onTap: () async {
                final chosen = await showModalBottomSheet<String>(
                  context: Get.context!,
                  builder: (_) {
                    return Container(
                      height: 300.h,
                      width: Get.width,

                      padding: EdgeInsets.symmetric(
                        horizontal: 18.w,
                        vertical: 10.h,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Container(
                              width: 30.w,
                              height: 4.h,

                              margin: EdgeInsets.only(bottom: 30.h),
                              decoration: BoxDecoration(
                                color: AppColors.grey.withAlpha(130),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                          ),

                          Text(
                            "profile_settings.selectGenderHint".trns(),
                            style: TextStyle(
                              letterSpacing: 0,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 20.h),
                          Expanded(
                            child: ListView(
                              children: items
                                  .map(
                                    (item) => ListTile(
                                      selectedTileColor: AppColors.grey
                                          .withAlpha(30),

                                      selectedColor: AppColors.textPrimary,
                                      selected: controller.text == item,
                                      title: Text(item),
                                      onTap: () =>
                                          Navigator.pop(Get.context!, item),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
                if (chosen != null) {
                  setState(() {
                    controller.text = chosen;
                  });
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.textfieldColor,
                  borderRadius: BorderRadius.circular(14.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        controller.text.isNotEmpty
                            ? controller.text.capitalizeFirst.toString()
                            : hint ?? "----",
                        style: TextStyle(
                          letterSpacing: 0,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: controller.text.isNotEmpty
                              ? AppColors.textPrimary
                              : AppColors.grey,
                        ),
                      ),
                    ),
                    if (icon != null)
                      Container(
                        margin: EdgeInsets.all(2.w),
                        child: CircleAvatar(
                          radius: 11.r,
                          backgroundColor: AppColors.grey.withAlpha(35),
                          child: Icon(icon, color: AppColors.textPrimary80),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
