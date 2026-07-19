import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../utils/constants/app_colors.dart';

class SettingsMenu extends StatelessWidget {
  const SettingsMenu({
    super.key,
    required this.icon,
    required this.title,
    this.isLogout = false,
    this.onTap,
    this.trailing,
  });

  final String icon;
  final String title;
  final bool isLogout;
  final void Function()? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 5.h),
          leading: SvgPicture.asset(
            icon,
            height: 20.h,
            width: 20.w,
            fit: BoxFit.cover,
          ),
          title: Text(
            title,
            style: TextStyle(
              color: isLogout ? AppColors.error : AppColors.textPrimary80,
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          trailing:
              trailing ??
              Icon(
                Icons.arrow_forward_ios,
                size: 15.sp,
                color: AppColors.arrowColor,
              ),
          onTap: onTap,
        ),
        Divider(height: 1.h, color: AppColors.disableColor),
      ],
    );
  }
}
