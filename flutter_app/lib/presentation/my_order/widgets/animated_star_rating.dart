import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

class AnimatedStarRating extends StatelessWidget {
  final RxInt rating;
  final int maxRating;

  const AnimatedStarRating({
    super.key,
    required this.rating,
    this.maxRating = 5,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        children: List.generate(maxRating, (index) {
          final isSelected = index < rating.value;

          return GestureDetector(
            onTap: () => rating.value = index + 1,
            child: AnimatedScale(
              scale: isSelected ? 1.1 : 1.0,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutBack,
              child: Padding(
                padding: EdgeInsets.only(right: 6.w),
                child: Icon(
                  Icons.star_rounded,
                  size: 24.sp,
                  color: isSelected
                      ? AppColors.warning
                      : AppColors.textfieldHintColor,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
