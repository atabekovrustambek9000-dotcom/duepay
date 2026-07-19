import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/constants/app_colors.dart';
import '../controller/kyc_history_controller.dart';
import '../model/kyc_history_response_model.dart';

class KycHistoryCard extends StatelessWidget {
  final KycItem item;
  final VoidCallback onTap;

  const KycHistoryCard({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final status = mapStatus(item.status);

    final ui = switch (status) {
      KycStatus.pending => (
        color: AppColors.pending,
        icon: Icons.autorenew,
        label: 'Pending',
      ),
      KycStatus.rejected => (
        color: AppColors.error,
        icon: Icons.close,
        label: 'Reject',
      ),
      KycStatus.approved => (
        color: AppColors.success,
        icon: Icons.check_circle,
        label: 'Approved',
      ),
    };

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.w),
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: AppColors.textPrimary.withValues(alpha: 0.03),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Image.network(
                  item.icon ?? "",
                  height: 24.h,
                  width: 24.w,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Icon(Icons.error, color: AppColors.error, size: 20.sp),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item.type ?? '',
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 13.w,
                    vertical: 5.h,
                  ),
                  decoration: BoxDecoration(
                    color: ui.color,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Icon(ui.icon, size: 15.sp, color: AppColors.white),
                      SizedBox(width: 4.w),
                      Text(
                        ui.label,
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: AppColors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
