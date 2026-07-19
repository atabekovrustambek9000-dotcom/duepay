import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import '../controller/bottom_navbar_controller.dart';
import '../models/bottom_nav_item.dart';
import '../widgets/navbar_item.dart';

class CustomBottomNav extends StatelessWidget {
  CustomBottomNav({super.key});

  final controller = Get.find<BottomNavController>();

  List<BottomNavItem> get items => [
    BottomNavItem(
      icon: AppImages.homeIcon,
      selectedIcon: AppImages.selectedHomeIcon,
      label: "bottomNavigation.home".trns(),
    ),
    BottomNavItem(
      icon: AppImages.paymentIcon,
      selectedIcon: AppImages.selectedPaymentIcon,
      label: "bottomNavigation.wallet".trns(),
    ),
    BottomNavItem(
      icon: AppImages.cardIcon,
      selectedIcon: AppImages.selectedCardIcon,
      label: "bottomNavigation.card".trns(),
    ),
    BottomNavItem(
      icon: AppImages.menuIcon,
      selectedIcon: AppImages.selectedMenuIcon,
      label: "bottomNavigation.menu".trns(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final index = controller.currentIndex.value;
      final count = items.length;

      return Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.06),
              blurRadius: 18,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 18.h, 16.w, 20.h),
              child: Row(
                children: List.generate(
                  count,
                  (i) => Expanded(
                    child: NavItem(
                      item: items[i],
                      isSelected: index == i,
                      index: i,
                      count: count,
                      onTap: () => controller.changeIndex(i),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
