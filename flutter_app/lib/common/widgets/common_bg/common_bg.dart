import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/constants/image_string.dart';

class CommonBg extends StatelessWidget {
  const CommonBg({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 231.h,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.commonBg),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
