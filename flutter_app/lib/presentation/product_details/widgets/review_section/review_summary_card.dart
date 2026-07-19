import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/widgets/extension/translation_extension.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../model/product_details_response_model.dart';
import 'rating_bar_row.dart';

class RatingSummaryCard extends StatelessWidget {
  const RatingSummaryCard({super.key, required this.reviews});

  final Reviews? reviews;

  @override
  Widget build(BuildContext context) {
    final total = reviews?.total ?? 0;
    final average = reviews?.average ?? 0;
    final counts = reviews?.countByRating ?? [];
    final filledStars = average.clamp(0, 5).floor();

    double ratioForStar(int star) {
      if (total == 0) return 0;
      final index = star - 1;
      if (index < 0 || index >= counts.length) return 0;
      return counts[index] / total;
    }

    return Container(
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                RatingBarRow(star: 5, value: ratioForStar(5)),
                RatingBarRow(star: 4, value: ratioForStar(4)),
                RatingBarRow(star: 3, value: ratioForStar(3)),
                RatingBarRow(star: 2, value: ratioForStar(2)),
                RatingBarRow(star: 1, value: ratioForStar(1)),
              ],
            ),
          ),
          SizedBox(width: 16.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                average.toStringAsFixed(1),
                style: TextStyle(fontSize: 40.sp, fontWeight: FontWeight.w600),
              ),
              Row(
                children: List.generate(
                  5,
                  (index) => Icon(
                    Icons.star,
                    size: 18.sp,
                    color: index < filledStars
                        ? AppColors.warning
                        : AppColors.disableStarColor,
                  ),
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                '$total ${"productDetails.review".trns()}',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.arrowColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
