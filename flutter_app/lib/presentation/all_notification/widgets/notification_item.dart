import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import '../model/notification_response_model.dart';

class NotificationItem extends StatelessWidget {
  final Notifications item;
  const NotificationItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      padding: EdgeInsets.all(15.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        image: item.isRead == true
            ? null
            : DecorationImage(
                image: AssetImage(AppImages.notificationBg),
                fit: BoxFit.cover,
              ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(
            AppImages.notificationTabIcon,
            height: 36.h,
            width: 36.w,
            fit: BoxFit.cover,
          ),
          SizedBox(width: 11.w),

          /// CONTENT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        item.title ?? '',
                        style: TextStyle(
                          fontSize: 15.sp,
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,

                      children: [
                        Icon(
                          Icons.access_time_filled,
                          size: 13.sp,
                          color: AppColors.fieldBorderColor,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          item.createdAt ?? '',
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: AppColors.profileTextColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 7.h),
                Text(
                  item.message ?? '',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.profileTextColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
