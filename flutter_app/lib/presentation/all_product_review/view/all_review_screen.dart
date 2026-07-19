import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/utils/helper/spin_loader.dart';

import '../../../../utils/constants/app_colors.dart';
import '../../../backend/public_api.dart';
import '../../product_details/widgets/review_section/ai_review_summary_bottom_sheet.dart';
import '../../product_details/widgets/review_section/review_header.dart';
import '../../product_details/widgets/review_section/review_summary_card.dart';
import '../../product_details/widgets/review_section/review_tile.dart';
import '../controller/all_review_controller.dart';

class AllReviewScreen extends StatefulWidget {
  const AllReviewScreen({
    super.key,
    required this.productId,
    required this.title,
  });

  final int productId;
  final String title;

  @override
  State<AllReviewScreen> createState() => _AllReviewScreenState();
}

class _AllReviewScreenState extends State<AllReviewScreen> {
  late final AllReviewController controller;
  late final String _tag;

  @override
  void initState() {
    super.initState();
    _tag = 'review-${widget.productId}';
    controller = Get.put(
      AllReviewController(
        publicApi: Get.find<PublicApi>(),
        productId: widget.productId,
        title: widget.title,
      ),
      tag: _tag,
    );
  }

  @override
  void dispose() {
    Get.delete<AllReviewController>(tag: _tag);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Obx(
        () => Column(
          children: [
            CommonHeader(
              title: "productDetails.review".trns(),
              scrollElevation: 1,
            ),
            Expanded(
              child: NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  controller.onScroll(notification.metrics);
                  return false;
                },
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(18.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ReviewHeader(
                        title: controller.title,
                        totalReviews: controller.summary.value?.total ?? 0,
                        showSeeAll: false,
                        showAiSummary: controller.reviewSummaryHtml.value
                            .trim()
                            .isNotEmpty,
                        onAiSummaryTap: () => AiReviewSummaryBottomSheet.show(
                          context,
                          controller.reviewSummaryHtml.value,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      if (controller.isLoading.value)
                        SpinLoader.loader(size: 120)
                      else
                        _ReviewListContent(controller: controller),
                      if (controller.isLoadingMore.value)
                        Padding(
                          padding: EdgeInsets.only(top: 20.h),
                          child: SpinLoader.loader(size: 60),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewListContent extends StatelessWidget {
  const _ReviewListContent({required this.controller});

  final AllReviewController controller;

  @override
  Widget build(BuildContext context) {
    final reviews = controller.reviews;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RatingSummaryCard(reviews: controller.summary.value),
        SizedBox(height: 24.h),
        if (reviews.isEmpty)
          Text(
            'empty.reviewEmpty'.trns(),
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.profileTextColor,
            ),
          )
        else
          ListView.separated(
            itemCount: reviews.length,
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
              final review = reviews[index];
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
