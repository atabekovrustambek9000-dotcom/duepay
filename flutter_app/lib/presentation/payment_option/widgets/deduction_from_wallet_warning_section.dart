import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

class DeductionFromWalletWarningSection extends StatelessWidget {
  const DeductionFromWalletWarningSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 12.h),
      child: DottedBorder(
        options: RoundedRectDottedBorderOptions(
          radius: Radius.circular(12.r),
          color: AppColors.warning,
          strokeWidth: 1,
          dashPattern: [6, 6],
        ),

        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
          decoration: BoxDecoration(
            color: AppColors.warning.withValues(alpha: 0.09),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            children: [
              Icon(Icons.info_outline, color: AppColors.warning, size: 22.r),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  "paymentOptions.initialDesc".trns(),
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
