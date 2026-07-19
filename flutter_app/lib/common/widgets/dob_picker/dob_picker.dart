import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../utils/constants/app_colors.dart';
import '../extension/translation_extension.dart';

class DobPicker extends StatelessWidget {
  const DobPicker({super.key, required this.controller, this.icon, this.hint});

  final TextEditingController controller;
  final IconData? icon;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            text: "Date of Birth".trns(),
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12.sp,
              color: AppColors.textPrimary,
            ),
            children: [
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
                final picked = await showDatePicker(
                  context: Get.context!,
                  initialDate:
                      DateTime.tryParse(controller.text) ?? DateTime.now(),
                  firstDate: DateTime(1900),
                  lastDate: DateTime.now(),
                );
                if (picked != null) {
                  setState(() {
                    controller.text = picked.toIso8601String().split('T')[0];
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
                            ? controller.text
                            : hint ?? "--/--/----",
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
                          child: Icon(icon, color: AppColors.grey),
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
