import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/widgets/common_network_image/common_network_image.dart';
import '../../../../utils/constants/app_colors.dart';

class ReviewTile extends StatelessWidget {
  final String? avatar;
  final String name;
  final int rating;
  final String time;
  final String review;
  final List<String> attachments;
  final void Function()? onTap;

  const ReviewTile({
    super.key,
    required this.avatar,
    required this.name,
    required this.rating,
    required this.time,
    required this.review,
    this.attachments = const [],
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasAvatar = avatar != null && avatar!.isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundImage: hasAvatar ? NetworkImage(avatar!) : null,
              backgroundColor: AppColors.background,
              child: hasAvatar
                  ? null
                  : Icon(
                      Icons.person,
                      size: 20.sp,
                      color: AppColors.profileTextColor,
                    ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Row(
                        children: List.generate(
                          5,
                          (index) => Icon(
                            Icons.star_rounded,
                            size: 15.sp,
                            color: index < rating
                                ? AppColors.warning
                                : AppColors.disableStarColor,
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        time,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.profileTextColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        if (attachments.isNotEmpty) ...[
          SizedBox(height: 12.h),
          Wrap(
            spacing: 10.w,
            runSpacing: 10.h,
            children: attachments.map((imageUrl) {
              return CommonNetworkImage(
                imageUrl: imageUrl,
                width: 80.w,
                height: 80.h,
                borderRadius: BorderRadius.circular(8.r),
              );
            }).toList(),
          ),
          SizedBox(height: 12.h),
        ],
        Text(
          review,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
            color: AppColors.fieldBorderColor,
          ),
        ),
      ],
    );
  }
}
