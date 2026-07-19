import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../utils/constants/app_colors.dart';

class ProfileMenuItem extends StatelessWidget {
  final String icon;
  final String title;
  final VoidCallback? onTap;
  final bool showDivider, isLogout;
  final Widget? trailing;

  const ProfileMenuItem({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
    this.showDivider = true,
    this.isLogout = false,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          onTap: onTap,
          contentPadding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 6.h),
          leading: SvgPicture.asset(
            icon,
            height: 20.h,
            width: 20.w,
            fit: BoxFit.cover,
          ),
          title: Text(
            title,
            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w500,
              color: isLogout ? AppColors.error : AppColors.profileTextColor,
            ),
          ),
          trailing:
              trailing ??
              Icon(
                Icons.arrow_forward_ios,
                size: 15.sp,
                color: AppColors.arrowColor,
              ),
        ),
        showDivider
            ? Divider(height: 1.h, color: AppColors.disableColor)
            : const SizedBox(),
      ],
    );
  }
}
