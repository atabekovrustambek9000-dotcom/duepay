import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:xanzu/common/widgets/common_button/app_button.dart';
import 'package:xanzu/presentation/my_wallet/model/upcoming_installment_reponse_model.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../../../common/widgets/extension/translation_extension.dart';

class UpcomingInstallmentGroupCard extends StatelessWidget {
  const UpcomingInstallmentGroupCard({
    super.key,
    required this.installments,
    required this.onPayNow,
    required this.onShowAll,
    required this.showAllVisible,
  });

  final List<UpcomingOrderList> installments;
  final ValueChanged<UpcomingOrderList> onPayNow;
  final VoidCallback onShowAll;
  final bool showAllVisible;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.03),
            blurRadius: 22,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'myWallet.upcomingInstallment'.trns(),
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              if (showAllVisible)
                InkWell(
                  onTap: onShowAll,
                  borderRadius: BorderRadius.circular(20.r),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 4.w,
                      vertical: 2.h,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "home.sectionHeading".trns(),
                          style: TextStyle(
                            color: AppColors.textPrimary60,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 16.h),
          ...installments.asMap().entries.map((entry) {
            final item = entry.value;
            return Column(
              children: [
                UpcomingInstallmentCard(
                  installment: item,
                  onPayNow: () => onPayNow(item),
                ),
                if (entry.key != installments.length - 1)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: Divider(height: 1.h, color: AppColors.borderColor),
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }
}

class UpcomingInstallmentCard extends StatelessWidget {
  const UpcomingInstallmentCard({
    super.key,
    required this.installment,
    required this.onPayNow,
  });

  final UpcomingOrderList installment;
  final VoidCallback onPayNow;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const _InstallmentIcon(),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${installment.productName ?? 'myWallet.installments'.trns()} #${installment.order?.orderNumber ?? '--'}",
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    _amountText(installment.dueAmount),
                    style: TextStyle(
                      color: AppColors.textPrimary60,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 10.w),
            AppButton(
              text: 'myWallet.payNow'.trns(),
              onPressed: onPayNow,
              height: 35.h,
              width: 95.w,
              borderRadius: 8.r,
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              textStyle: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _amountText(String? amount) {
    if (amount == null || amount.trim().isEmpty) return '0.00';
    final trimmed = amount.trim();
    if (trimmed.startsWith('\$')) return trimmed;
    return trimmed;
  }
}

class _InstallmentIcon extends StatelessWidget {
  const _InstallmentIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40.w,
      height: 40.w,
      decoration: BoxDecoration(
        color: AppColors.bottomNavBackground,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Center(
            child: Icon(
              Icons.calendar_month,
              color: AppColors.primary,
              size: 24.sp,
            ),
          ),
          Positioned(
            right: 8.w,
            bottom: 8.h,
            child: Container(
              width: 12.w,
              height: 12.w,
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.schedule,
                size: 12.sp,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
