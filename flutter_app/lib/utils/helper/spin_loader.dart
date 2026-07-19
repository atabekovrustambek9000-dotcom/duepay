import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import '../constants/image_string.dart';

class SpinLoader {
  static Widget loader({double size = 170.0}) {
    return Center(
      child: Lottie.asset(
        AppImages.loaderJson,
        width: size.w,
        height: size.h,
        frameRate: FrameRate.max,
        repeat: true,
      ),
    );
  }
}
