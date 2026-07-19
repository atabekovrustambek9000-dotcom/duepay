import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/auth_text_field/auth_text_field.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';

import '../../../common/widgets/common_page/common_page.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import '../../../utils/device/device_utlities.dart';
import '../../../utils/snackbar/snackbar_helper.dart';
import '../controller/kyc_controller.dart';
import '../model/kyc_response_model.dart';

class KycStepScreen extends StatelessWidget {
  const KycStepScreen({super.key, required this.controller});
  final KycController controller;

  @override
  Widget build(BuildContext context) {
    final fields = controller.selectedKyc.value?.fields ?? [];

    return CommonPage(
      child: Column(
        children: [
          Obx(
            () => CommonHeader(
              title: controller.selectedKyc.value?.name ?? '',
              onPressed: controller.previousStep,
            ),
          ),
          const SizedBox(height: 20),
          Obx(
            () => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: LinearProgressIndicator(
                value: (controller.currentStep.value + 1) / fields.length,
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// Page View
          Expanded(
            child: PageView.builder(
              key: ValueKey(controller.selectedKyc.value?.id ?? ''),
              controller: controller.pageController,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: fields.length,
              itemBuilder: (_, index) {
                final field = fields[index];
                return _buildStep(field);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep(Field field) {
    return Padding(
      padding: EdgeInsets.all(20.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// Dynamic Title
          Text(
            field.title ?? '',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 8.sp),

          /// Dynamic Description
          Text(
            field.description ?? '',
            style: TextStyle(
              color: AppColors.textfieldLevelColor,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),

          SizedBox(height: 40.h),

          /// Dynamic Content
          Expanded(child: _buildFieldWidget(field)),

          /// Bottom Button
          Obx(() => _buildBottomButton(field)),
          SizedBox(height: 10.h),
        ],
      ),
    );
  }

  Widget _buildFieldWidget(Field field) {
    switch (field.type) {
      case 'text':
        return AuthTextField(
          controller: controller.getTextController(field.id.toString()),
          label: field.title ?? '',
          hintText: field.title ?? '',
          showLevel: false,
        );

      case 'camera':
        return Obx(() {
          final file = controller.pickImage[field.id.toString()];
          final isSubmitting = controller.isSubmitting.value;

          return Column(
            children: [
              DottedBorder(
                options: RoundedRectDottedBorderOptions(
                  radius: Radius.circular(16.r),
                  color: AppColors.selected,
                  strokeWidth: 2,
                  dashPattern: [8, 8],
                ),
                child: Container(
                  height: 186.h,
                  width: double.infinity,
                  padding: EdgeInsets.all(8.r),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: file == null
                      ? Image.network(
                          field.instructionImage ?? "",
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Image.asset(AppImages.cameraIcon),
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(12.r),
                          child: Image.file(file, fit: BoxFit.cover),
                        ),
                ),
              ),
              Spacer(),

              AbsorbPointer(
                absorbing: isSubmitting,
                child: Opacity(
                  opacity: isSubmitting ? 0.6 : 1,
                  child: AppButton(
                    onPressed: () =>
                        controller.pickImageFromCamera(field.id.toString()),
                    text: file == null
                        ? "kycVerification.takePhoto".trns()
                        : "kycVerification.retake".trns(),
                    prefixIcon: Icon(Icons.camera_alt_outlined, size: 20.sp),
                  ),
                ),
              ),

              SizedBox(height: 20.h),
            ],
          );
        });

      case 'file':
        return Obx(() {
          final file = controller.pickedFiles[field.id.toString()];
          final isSubmitting = controller.isSubmitting.value;

          return Column(
            children: [
              DottedBorder(
                options: RoundedRectDottedBorderOptions(
                  radius: Radius.circular(16.r),
                  color: AppColors.selected,
                  strokeWidth: 2,
                  dashPattern: [8, 8],
                ),
                child: Container(
                  height: 186.h,
                  width: double.infinity,
                  padding: EdgeInsets.all(8.r),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: file == null
                      ? Image.network(
                          field.instructionImage ?? "",
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Image.asset(AppImages.fileIcon),
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(12.r),
                          child: Image.file(file, fit: BoxFit.cover),
                        ),
                ),
              ),
              Spacer(),
              AbsorbPointer(
                absorbing: isSubmitting,
                child: Opacity(
                  opacity: isSubmitting ? 0.6 : 1,
                  child: AppButton(
                    onPressed: () => controller.pickFile(field.id.toString()),
                    text: "kycVerification.pickFile".trns(),
                    prefixIcon: Icon(Icons.attach_file_outlined, size: 20.sp),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
            ],
          );
        });

      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildBottomButton(Field field) {
    final isRequired = field.validation == 'required';

    return AppButton(
      onPressed: () async {
        AppDeviceUtils.hideKeyboard();
        bool canProceed = true;

        if (isRequired) {
          if (field.type == 'text' || field.type == 'textarea') {
            final text = controller.getTextController(field.id.toString()).text;
            if (text.isEmpty) canProceed = false;
          }

          if (field.type == 'camera') {
            if (!controller.pickImage.containsKey(field.id.toString())) {
              canProceed = false;
            }
          }

          if (field.type == 'file') {
            if (!controller.pickedFiles.containsKey(field.id.toString())) {
              canProceed = false;
            }
          }
        }

        if (!canProceed) {
          ToastService.showError("kycVerification.fillRequiredFields".trns());
          return;
        }

        if (controller.isLastStep()) {
          await controller.submitKyc();
        } else {
          controller.nextStep();
        }
      },
      isLoading: controller.isSubmitting.value,
      text: controller.isLastStep()
          ? "kycVerification.submit".trns()
          : "kycVerification.continue".trns(),
    );
  }
}
