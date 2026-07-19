import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common/widgets/extension/string_extension.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../common/widgets/info_tile/info_tile.dart';
import '../../../utils/constants/app_colors.dart';
import '../model/all_transaction_response_model.dart';
import '../model/transaciton_status_item.dart';

class TransactionDetailsSheet extends StatelessWidget {
  final Transaction transaction;
  const TransactionDetailsSheet({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final statusItem = TransactionStatusMapper.fromStatus(transaction.status);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 11.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24.r),
          topRight: Radius.circular(24.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Drag handle
          Center(
            child: Container(
              width: 30.w,
              height: 4.h,
              margin: EdgeInsets.only(bottom: 19.h),
              decoration: BoxDecoration(
                color: AppColors.grey.withAlpha(130),
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
          ),

          SizedBox(height: 16.h),

          /// Title + Amount
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                transaction.type?.toReadableText() ?? '',
                style: TextStyle(
                  letterSpacing: 0,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                transaction.finalAmount.toString(),
                style: TextStyle(
                  letterSpacing: 0,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.green,
                ),
              ),
            ],
          ),

          SizedBox(height: 10.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                transaction.createdAt ?? "",
                style: TextStyle(
                  letterSpacing: 0,
                  color: AppColors.fieldBorderColor,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                transaction.method?.toReadableText() ?? "",
                style: TextStyle(
                  letterSpacing: 0,
                  color: AppColors.textPrimary,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          SizedBox(height: 30.h),

          Text(
            "allTransaction.description".trns(),
            style: TextStyle(
              letterSpacing: 0,
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            transaction.description ?? "",
            style: TextStyle(
              letterSpacing: 0,
              fontSize: 14.sp,
              color: AppColors.fieldBorderColor,
              fontWeight: FontWeight.w400,
            ),
          ),

          SizedBox(height: 30.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.r),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.borderColor),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Column(
              children: [
                InfoTile(
                  label: "allTransaction.transactionId".trns(),
                  value: transaction.tnx.toString(),
                ),
                InfoTile(
                  label: "allTransaction.paymentMethod".trns(),
                  value: transaction.method?.toReadableText() ?? "",
                ),
                InfoTile(
                  label: "allTransaction.status".trns(),
                  value: statusItem.label,
                  isStatus: true,
                  statusBg: statusItem.color.withValues(alpha: 0.14),
                  valueColor: statusItem.textColor ?? statusItem.color,
                ),
                InfoTile(
                  label: "allTransaction.payCurrency".trns(),
                  value: transaction.payCurrency ?? "N/A",
                ),
                InfoTile(
                  label: "allTransaction.amount".trns(),
                  value: transaction.amount ?? "0.00",
                  valueColor: Colors.red,
                ),
                InfoTile(
                  label: "allTransaction.deliveryCharge".trns(),
                  value: transaction.charge ?? "0.00",
                ),
                InfoTile(
                  label: "allTransaction.total".trns(),
                  value: transaction.finalAmount ?? "0.00",
                ),
              ],
            ),
          ),

          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
