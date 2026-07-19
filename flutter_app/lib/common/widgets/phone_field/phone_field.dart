import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/constants/app_colors.dart';

class PhoneField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final String countryCode;
  final String? Function(String?)? validator;
  final bool isRequired;

  const PhoneField({
    super.key,
    required this.hintText,
    required this.controller,
    required this.countryCode,
    this.validator,
    this.isRequired = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        TextFormField(
          controller: controller,
          validator: validator,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          keyboardType: TextInputType.phone,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 15.sp,
            letterSpacing: 0,
            fontWeight: FontWeight.w600,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(
              color: AppColors.textPrimary60,
              fontSize: 15.sp,
              letterSpacing: 0,
              fontWeight: FontWeight.w600,
            ),
            filled: true,
            fillColor: AppColors.white,
            suffixIcon: Padding(
              padding: const EdgeInsets.only(right: 6.0).r,
              child: Icon(
                Icons.phone,
                color: AppColors.textPrimary60,
                size: 20.sp,
              ),
            ),
            prefixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    countryCode,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary60,
                    ),
                  ),
                ),
              ],
            ),
            contentPadding: .symmetric(horizontal: 16.w, vertical: 14.h),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5).w,
              borderSide: BorderSide(
                color: AppColors.textPrimary.withValues(alpha: 0.16),
              ),
            ),
            border: OutlineInputBorder(
              borderRadius: .circular(5).w,
              borderSide: .none,
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: .circular(5).w,
              borderSide: const BorderSide(color: AppColors.error),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: .circular(5).w,
              borderSide: BorderSide(color: AppColors.blue.withAlpha(200)),
            ),
          ),
        ),
      ],
    );
  }
}
