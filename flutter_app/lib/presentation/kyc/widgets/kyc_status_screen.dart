import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/image_string.dart';

class KycStatusScreen {
  static Widget status({bool isSuccess = true}) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            AppImages.noData,
            width: 80.w,
            height: 80.h, 
            fit: BoxFit.cover,
          ),
          SizedBox(height: 20.h),
          Text(
            isSuccess
                ? 'kycVerification.kycSuccess'.trns()
                : 'kycVerification.kycPending'.trns(),
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
