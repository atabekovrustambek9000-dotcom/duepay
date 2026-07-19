import 'package:flutter/material.dart';
import '../../../utils/constants/app_colors.dart';

class TransactionStatusItem {
  final String key;
  final String label;
  final Color color;
  final Color? textColor;
  final IconData icon;

  TransactionStatusItem({
    required this.key,
    required this.label,
    required this.color,
    this.textColor,
    required this.icon,
  });
}

class TransactionStatusMapper {
  static final List<TransactionStatusItem> items = [
    TransactionStatusItem(
      key: 'success',
      label: 'Success',
      color: AppColors.success,
      textColor: AppColors.textPrimary,
      icon: Icons.check_circle,
    ),
    TransactionStatusItem(
      key: 'pending',
      label: 'Pending',
      color: AppColors.orange,
      icon: Icons.schedule,
    ),
    TransactionStatusItem(
      key: 'failed',
      label: 'Failed',
      color: AppColors.error,
      icon: Icons.cancel,
    ),
    TransactionStatusItem(
      key: 'cancelled',
      label: 'Cancelled',
      color: AppColors.error,
      icon: Icons.cancel,
    ),
    TransactionStatusItem(
      key: 'refunded',
      label: 'Refunded',
      color: AppColors.error,
      icon: Icons.keyboard_return_rounded,
    ),
    TransactionStatusItem(
      key: 'partially_paid',
      label: 'Partially Paid',
      color: AppColors.orange,
      icon: Icons.pie_chart,
    ),
  ];

  static TransactionStatusItem fromStatus(String? status) {
    final normalizedStatus = status?.trim().toLowerCase();

    return items.firstWhere(
      (item) => item.key.toLowerCase() == normalizedStatus,
      orElse: () => TransactionStatusItem(
        key: normalizedStatus ?? 'unknown',
        label: status?.trim().isNotEmpty == true ? status!.trim() : 'Unknown',
        color: AppColors.textPrimary30,
        icon: Icons.info_outline,
      ),
    );
  }
}
