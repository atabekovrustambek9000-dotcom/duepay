import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:xanzu/common/widgets/common_network_image/common_network_image.dart';

import '../../../common/widgets/extension/string_extension.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../model/referral_list_response_model.dart';

class ReferralListTile extends StatelessWidget {
  final ReferHistory history;
  const ReferralListTile({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 12.w),
        leading: CommonNetworkImage(
          imageUrl: history.avatar ?? '',
          width: 40.w,
          height: 40.h,
          borderRadius: BorderRadius.circular(60.r),
        ),
        title: Text(
          history.fullName?.toReadableText() ?? '',
          style: TextStyle(
            letterSpacing: 0,
            fontWeight: FontWeight.w600,
            fontSize: 14.sp,
            color: AppColors.textPrimary,
          ),
        ),
        subtitle: Padding(
          padding: EdgeInsets.only(top: 6.h),
          child: Text(
            history.createdAt ?? '',
            style: TextStyle(
              letterSpacing: 0,
              color: AppColors.textPrimary60,
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        trailing: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              history.referralProfit ?? '0',
              style: TextStyle(
                letterSpacing: 0,
                fontWeight: FontWeight.w700,
                fontSize: 15.sp,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              history.status == 1
                  ? "referral.active".trns()
                  : "referral.inactive".trns(),

              style: TextStyle(
                letterSpacing: 0,
                color: history.status == 1
                    ? AppColors.success
                    : AppColors.error,
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
