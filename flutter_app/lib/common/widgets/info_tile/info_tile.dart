import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/constants/app_colors.dart';

class InfoTile extends StatelessWidget {
  const InfoTile({
    super.key,
    required this.label,
    required this.value,
    this.valueColor = AppColors.textPrimary,
    this.statusBg = AppColors.success,
    this.isStatus = false,
  });

  final String label, value;
  final Color valueColor, statusBg;
  final bool isStatus;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              letterSpacing: 0,
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.profileTextColor,
            ),
          ),
          SizedBox(width: 10.w),
          if (isStatus)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 5.h),
              decoration: BoxDecoration(
                color: statusBg,
                borderRadius: BorderRadius.circular(23.r),
              ),
              child: Text(
                value,
                style: TextStyle(
                  color: valueColor,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          else ...[
            Expanded(
              child: Text(
                value,
                maxLines: 2,
                textAlign: TextAlign.end,
                style: TextStyle(
                  letterSpacing: 0,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  color: valueColor,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
