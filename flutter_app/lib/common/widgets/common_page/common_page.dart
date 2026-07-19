import 'package:flutter/material.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';

class CommonPage extends StatelessWidget {
  const CommonPage({required this.child, this.appBar, this.color, super.key});

  final Widget child;
  final PreferredSizeWidget? appBar;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: color ?? AppColors.background,
      extendBodyBehindAppBar: true,
      appBar: appBar,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            alignment: Alignment.topCenter,
            image: AssetImage(AppImages.commonBg),
          ),
        ),
        child: child,
      ),
    );
  }
}
