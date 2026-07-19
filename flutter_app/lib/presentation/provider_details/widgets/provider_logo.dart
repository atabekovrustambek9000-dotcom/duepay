import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common/widgets/common_network_image/common_network_image.dart';
import '../../../utils/helper/spin_loader.dart';

class ProviderLogo extends StatelessWidget {
  const ProviderLogo({
    super.key,
    required this.imageUrl,
    required this.isLoading,
  });

  final String imageUrl;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    if (isLoading && imageUrl.isEmpty) {
      return SizedBox(
        height: 90.h,
        width: 90.w,
        child: SpinLoader.loader(size: 60),
      );
    }

    return CommonNetworkImage(
      imageUrl: imageUrl,
      height: 90.h,
      width: 90.w,
      fit: BoxFit.contain,
    );
  }
}
