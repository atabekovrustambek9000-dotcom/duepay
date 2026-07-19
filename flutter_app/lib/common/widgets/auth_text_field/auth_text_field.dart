import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../utils/constants/app_colors.dart';

class AuthTextField extends StatefulWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;
  final bool isPassword;
  final bool isVisible, isRequired;
  final VoidCallback? onVisibilityToggle;
  final IconData? icon;
  final bool showIcon;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final TextInputType? keyboardType;
  final FontWeight? labelFontWeight;
  final double? labelFontSize;
  final int? maxLines;
  final String symbol;
  final bool readOnly;
  final void Function()? onTap;
  final bool showLevel;
  final List<String>? autofillHints;
  final VoidCallback? onEditingComplete;
  final TextInputAction? textInputAction;
  final String? preImage;
  final double contentHorizontalPadding;
  final TextAlign textAlign;

  const AuthTextField({
    super.key,
    this.label = '',
    required this.hintText,
    required this.controller,
    this.icon,
    this.isPassword = false,
    this.isVisible = false,
    this.isRequired = true,
    this.showIcon = false,
    this.onVisibilityToggle,
    this.validator,
    this.onChanged,
    this.keyboardType,
    this.labelFontWeight = FontWeight.w600,
    this.labelFontSize,
    this.maxLines = 1,
    this.symbol = '',
    this.readOnly = false,
    this.onTap,
    this.showLevel = true,
    this.autofillHints,
    this.onEditingComplete,
    this.textInputAction,
    this.preImage,
    this.contentHorizontalPadding = 16,
    this.textAlign = TextAlign.start,
  });

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.showLevel) ...[
          Text.rich(
            TextSpan(
              text: "${widget.label} ",
              style: TextStyle(
                fontWeight: widget.labelFontWeight,
                fontSize: widget.labelFontSize ?? 12.sp,
                color: AppColors.textPrimary,
              ),
              children: [
                widget.isRequired && widget.label.isNotEmpty
                    ? const TextSpan(
                        text: "*",
                        style: TextStyle(color: AppColors.error),
                      )
                    : const TextSpan(),
              ],
            ),
          ),
          SizedBox(height: 10.h),
        ],
        GestureDetector(
          child: AnimatedBuilder(
            animation: _focusNode,
            builder: (context, child) {
              return TextFormField(
                focusNode: _focusNode,
                textAlign: widget.textAlign,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                controller: widget.controller,
                obscureText: widget.isPassword && !widget.isVisible,
                validator: widget.validator,
                readOnly: widget.readOnly,
                maxLines: widget.maxLines,
                onChanged: widget.onChanged,
                onTap: widget.onTap,
                keyboardType: widget.keyboardType,
                autofillHints: widget.autofillHints,
                onEditingComplete: widget.onEditingComplete,
                textInputAction: widget.textInputAction,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14.sp,
                  letterSpacing: 0,
                  fontWeight: FontWeight.w600,
                ),
                decoration: InputDecoration(
                  hintText: widget.hintText,
                  hintStyle: TextStyle(
                    color: AppColors.textfieldHintColor,
                    fontSize: 14.sp,
                    letterSpacing: 0,
                    fontWeight: FontWeight.w600,
                  ),

                  filled: true,
                  fillColor: _focusNode.hasFocus
                      ? AppColors.transparent
                      : AppColors.textfieldColor,
                  suffixIcon: widget.isPassword
                      ? GestureDetector(
                          onTap: widget.onVisibilityToggle,
                          child: Padding(
                            padding: .only(right: 6.0.r),
                            child: Icon(
                              widget.isVisible
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: AppColors.textPrimary60,
                            ),
                          ),
                        )
                      : null,
                  prefixIcon: widget.showIcon
                      ? Padding(
                          padding: EdgeInsets.only(left: 12.w, right: 8.w),
                          child: widget.preImage != null
                              ? SvgPicture.asset(
                                  widget.preImage!,
                                  width: 17.w,
                                  height: 17.h,
                                  fit: BoxFit.contain,
                                  colorFilter: const ColorFilter.mode(
                                    AppColors.textPrimary,
                                    BlendMode.srcIn,
                                  ),
                                )
                              : Icon(
                                  widget.icon ?? Icons.person,
                                  size: 20.sp,
                                  color: AppColors.textPrimary60,
                                ),
                        )
                      : null,

                  prefixIconConstraints: const BoxConstraints(
                    minWidth: 0,
                    minHeight: 0,
                  ),

                  contentPadding: .symmetric(
                    vertical: 16.h,
                    horizontal: widget.preImage != null
                        ? 0.w
                        : widget.contentHorizontalPadding,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14).w,
                    borderSide: BorderSide(color: AppColors.transparent),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14).w,
                    borderSide: BorderSide(
                      color: AppColors.fieldBorderColor,
                      width: 1,
                    ),
                  ),

                  // Error border
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14).w,
                    borderSide: const BorderSide(color: AppColors.error),
                  ),

                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14).w,
                    borderSide: const BorderSide(
                      color: AppColors.error,
                      width: 1,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
