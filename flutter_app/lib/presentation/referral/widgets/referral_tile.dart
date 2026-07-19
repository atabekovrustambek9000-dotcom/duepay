import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../model/referral_tree_resonse_model.dart';

class ReferralTile extends StatelessWidget {
  final Tree node;
  final bool isExpanded;
  final VoidCallback? onTap;
  final int level;
  final bool isRoot;
  final bool isLastChild;

  const ReferralTile({
    super.key,
    required this.node,
    required this.isExpanded,
    required this.onTap,
    required this.level,
    this.isRoot = false,
    this.isLastChild = false,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          /// TREE CONNECTOR COLUMN
          if (!isRoot)
            SizedBox(
              width: 40.w,
              child: Column(
                children: [
                  // Top vertical line
                  Expanded(
                    child: Container(
                      width: 2.w,
                      color: AppColors.primary.withValues(alpha: 0.4),
                    ),
                  ),

                  // Horizontal branch line
                  Container(
                    height: 2.h,
                    width: 20.w,
                    color: AppColors.primary.withValues(alpha: 0.4),
                  ),

                  // Bottom vertical line (hide if last child)
                  Expanded(
                    child: isLastChild
                        ? SizedBox()
                        : Container(
                            width: 2.w,
                            color: AppColors.primary.withValues(alpha: 0.4),
                          ),
                  ),
                ],
              ),
            ),

          /// CARD
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: 14.h),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                decoration: BoxDecoration(
                  color: isRoot
                      ? AppColors.primary.withValues(alpha: 0.1)
                      : AppColors.white,
                  borderRadius: BorderRadius.circular(isRoot ? 20.r : 12.r),
                  border: Border.all(
                    color: isRoot
                        ? AppColors.primary
                        : AppColors.primary.withValues(alpha: 0.8),
                    width: isRoot ? 2.w : 1.w,
                  ),
                ),
                child: Row(
                  children: [
                    /// Avatar
                    CircleAvatar(
                      radius: 24.r,
                      backgroundImage: node.avatar != null
                          ? NetworkImage(node.avatar!)
                          : null,
                    ),

                    SizedBox(width: 14.w),

                    /// Name + subtitle
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            node.fullName ?? "",
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            isRoot
                                ? "${"referral.tile".trns()} · ${node.referrals?.length ?? 0} ${"referral.directRef".trns()}"
                                : "${node.createdAt} · ${node.referrals?.length ?? 0} ${"referral.ref".trns()}",
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: AppColors.textfieldLevelColor,
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// YOU Badge
                    if (isRoot)
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.ticketBtn,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          "referral.you".trns(),
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                    if (node.referrals!.isNotEmpty)
                      GestureDetector(
                        onTap: onTap,
                        child: Icon(
                          isExpanded
                              ? Icons.keyboard_arrow_down
                              : Icons.keyboard_arrow_right,
                          size: 22.w,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
