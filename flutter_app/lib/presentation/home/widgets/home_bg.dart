import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/constants/image_string.dart';

class HomeBg extends StatelessWidget {
  const HomeBg({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180.h,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.homeBg),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
