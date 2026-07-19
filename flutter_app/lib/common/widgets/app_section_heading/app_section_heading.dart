import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/constants/app_colors.dart';
import '../extension/translation_extension.dart';

class AppSectionHeading extends StatelessWidget {
  const AppSectionHeading({
    super.key,
    required this.text,
    this.onPressed,
    this.leftPadding,
    this.rightPadding,
  });

  final String text;
  final VoidCallback? onPressed;
  final double? leftPadding, rightPadding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: leftPadding ?? 18.w,
        right: rightPadding ?? 18.w,
      ),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Text(
            text,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          if (onPressed != null)
            InkWell(
              onTap: onPressed,
              child: Text(
                "home.sectionHeading".trns(),
                style: TextStyle(
                  color: AppColors.textPrimary60,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
