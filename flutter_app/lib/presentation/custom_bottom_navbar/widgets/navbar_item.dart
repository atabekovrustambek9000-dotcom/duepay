import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../utils/constants/app_colors.dart';
import '../models/bottom_nav_item.dart';

class NavItem extends StatelessWidget {
  final BottomNavItem item;
  final bool isSelected;
  final VoidCallback onTap;
  final int index;
  final int count;

  const NavItem({
    super.key,
    required this.item,
    required this.isSelected,
    required this.onTap,
    required this.index,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    final Color itemColor = isSelected
        ? AppColors.textPrimary
        : AppColors.textPrimary40;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: SvgPicture.asset(
              isSelected ? item.selectedIcon : item.icon,
              height: 20.h,
              width: 20.w,
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            item.label,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
              color: itemColor,
            ),
          ),
        ],
      ),
    );
  }
}
