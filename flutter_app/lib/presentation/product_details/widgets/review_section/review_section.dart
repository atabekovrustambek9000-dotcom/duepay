import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/presentation/all_product_review/view/all_review_screen.dart';

import '../../../../common/widgets/extension/translation_extension.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../controller/product_details_controller.dart';
import '../../model/product_details_response_model.dart';
import 'ai_review_summary_bottom_sheet.dart';
import 'review_header.dart';
import 'review_summary_card.dart';
import 'review_tile.dart';

class ReviewSection extends GetView<ProductDetailsController> {
  const ReviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ReviewHeader(
            title: controller.product.value?.productName ?? '',
            totalReviews: controller.product.value?.reviews?.total ?? 0,
            showAiSummary:
                controller.product.value?.reviews?.reviewSummary
                    ?.trim()
                    .isNotEmpty ??
                false,
            onAiSummaryTap: () => AiReviewSummaryBottomSheet.show(
              context,
              controller.product.value?.reviews?.reviewSummary ?? '',
            ),
            onSeeAll: () {
              final productId = controller.product.value?.id;
              if (productId != null) {
                Get.to(
                  () => AllReviewScreen(
                    productId: productId,
                    title: controller.product.value?.productName ?? '',
                  ),
                );
              }
            },
          ),
          SizedBox(height: 16.h),
          _ReviewListContent(reviews: controller.product.value?.reviews),
        ],
      ),
    );
  }
}

class _ReviewListContent extends StatelessWidget {
  const _ReviewListContent({required this.reviews});

  final Reviews? reviews;

  @override
  Widget build(BuildContext context) {
    final reviewList = reviews?.list ?? [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RatingSummaryCard(reviews: reviews),
        SizedBox(height: 24.h),
        if (reviewList.isEmpty)
          Padding(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            child: Text(
              'productDetails.noReview'.trns(),
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.profileTextColor,
              ),
            ),
          )
        else
          ListView.separated(
            itemCount: reviewList.length,
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder: (BuildContext context, int index) => Padding(
              padding: EdgeInsets.symmetric(vertical: 24.h),
              child: const Divider(
                height: 1,
                thickness: 1,
                color: AppColors.disableColor,
              ),
            ),
            itemBuilder: (BuildContext context, int index) {
              final review = reviewList[index];
              return ReviewTile(
                avatar: review.buyerAvatar,
                name: review.buyerName ?? '',
                rating: review.rating ?? 0,
                time: review.created ?? '',
                review: review.review ?? '',
                attachments: review.attachments ?? const [],
              );
            },
          ),
      ],
    );
  }
}
