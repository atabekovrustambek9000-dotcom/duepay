import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';


import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import '../extension/translation_extension.dart';

class EmptyScreen {
  static Widget empty({double size = 90.0, String? title, String? image}) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            image ?? AppImages.noData,
            height: size.h,
            width: size.w,
          ),
          Text(
            title ?? 'emptyScreen.title'.trns(),
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.arrowColor,
            ),
          ),
        ],  
      ),
    );
  }
}
