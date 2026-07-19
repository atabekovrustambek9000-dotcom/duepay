import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../app/routes/routes.dart';

class CommonHeader extends StatelessWidget implements PreferredSizeWidget {
  const CommonHeader({
    super.key,
    required this.title,
    this.trailing,
    this.backToDashboard = false,
    this.showBackArrow = true,
    this.textAlign = TextAlign.center,
    this.scrollElevation = 0.0,
    this.color,
    this.onPressed,
    this.brightness = Brightness.dark,
    this.toolbarHeight,
  });

  final String title;
  final Widget? trailing;
  final bool backToDashboard, showBackArrow;
  final TextAlign textAlign;
  final double scrollElevation;
  final Color? color;
  final void Function()? onPressed;
  final Brightness brightness;
  final double? toolbarHeight;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: brightness,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: brightness,
      ),
      automaticallyImplyLeading: false,
      elevation: 0,
      backgroundColor: Colors.transparent,
      scrolledUnderElevation: scrollElevation,
      centerTitle: textAlign == TextAlign.center,
      toolbarHeight: toolbarHeight?.h,
      leadingWidth: 56.w,
      leading: showBackArrow
          ? IconButton(
              onPressed:
                  onPressed ??
                  () => backToDashboard
                      ? Get.offAllNamed(BaseRoute.dashboard)
                      : Get.back(),
              icon: Icon(Icons.arrow_back_ios_new, size: 20.sp, color: color),
            )
          : null,

      title: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),

      // Trailing Widget Logic
      actions: [
        if (trailing != null)
          Padding(
            padding: EdgeInsets.only(right: 18.w),
            child: Center(child: trailing!),
          ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(60);
}
