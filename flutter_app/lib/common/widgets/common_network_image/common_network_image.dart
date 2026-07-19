import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

class CommonNetworkImage extends StatelessWidget {
  final String imageUrl;
  final String? heroTag;
  final double? height;
  final double? width;
  final BoxFit fit;
  final Widget? placeholder;
  final BorderRadius? borderRadius, errorBorderRadius;
  final Color? color;

  const CommonNetworkImage({
    super.key,
    required this.imageUrl,
    this.heroTag,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
    this.placeholder,
    this.borderRadius,
    this.errorBorderRadius,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    Widget imageWidget = ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(0),
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        height: height,
        width: width,
        fit: fit,
        color: color,
        fadeInDuration: const Duration(milliseconds: 250),
        placeholderFadeInDuration: Duration.zero,
        placeholder: (context, url) => _buildShimmer(),
        errorWidget: (context, url, error) =>
            placeholder ??
            Container(
              height: height,
              width: Get.width,
              decoration: BoxDecoration(
                color: AppColors.textfieldColor,
                borderRadius: errorBorderRadius ?? BorderRadius.circular(15.r),
              ),
              child: Icon(
                Icons.broken_image_rounded,
                color: AppColors.textSecondary.withValues(alpha: 0.4),
                size: (height != null && height! < 60.h) ? 24.sp : 42.sp,
              ),
            ),
      ),
    );

    if (heroTag != null) {
      return Hero(
        tag: heroTag!,
        transitionOnUserGestures: true,
        child: Material(color: Colors.transparent, child: imageWidget),
      );
    }

    return imageWidget;
  }

  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: AppColors.primary40,
      highlightColor: AppColors.primary.withValues(alpha: 0.1),
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          borderRadius: borderRadius ?? BorderRadius.circular(10.r),
          color: AppColors.white,
        ),
      ),
    );
  }
}
