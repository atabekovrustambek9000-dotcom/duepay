import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/constants/app_colors.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double? width;
  final double? height;
  final double? borderRadius;
  final Color backgroundColor;
  final Color borderColor;
  final TextStyle? textStyle;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final EdgeInsetsGeometry? padding;
  final bool isLoading;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.width,
    this.height,
    this.borderRadius,
    this.borderColor = Colors.transparent,
    this.backgroundColor = AppColors.primary,
    this.textStyle,
    this.prefixIcon,
    this.suffixIcon,
    this.padding,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 52.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 14.r),
            side: BorderSide(color: borderColor),
          ),
          padding: padding ?? const EdgeInsets.all(0),
          elevation: 0,
        ),
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? SizedBox(
                width: 24.w,
                height: 24.h,
                child: CupertinoActivityIndicator(
                  color: AppColors.primary,
                  radius: 12.r,
                ),
              )
            : Row(
                mainAxisAlignment: .center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (prefixIcon != null) ...[
                    prefixIcon!,
                    SizedBox(width: 6.w),
                  ],
                  Text(
                    text,
                    style:
                        textStyle ??
                        TextStyle(
                          fontSize: 15.sp,
                          letterSpacing: 0,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                  ),
                  if (suffixIcon != null) ...[
                    SizedBox(width: 6.w),
                    suffixIcon!,
                  ],
                ],
              ),
      ),
    );
  }
}
