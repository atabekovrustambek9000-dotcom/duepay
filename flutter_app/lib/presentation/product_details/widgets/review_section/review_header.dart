import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../../../../common/widgets/extension/translation_extension.dart';

class ReviewHeader extends StatelessWidget {
  final String title;
  final int totalReviews;
  final bool showSeeAll;
  final bool showAiSummary;
  final bool isAddingReview;
  final VoidCallback? onTap;
  final VoidCallback? onSeeAll;
  final VoidCallback? onAiSummaryTap;

  const ReviewHeader({
    super.key,
    required this.title,
    required this.totalReviews,
    this.showSeeAll = true,
    this.showAiSummary = false,
    this.isAddingReview = false,
    this.onTap,
    this.onSeeAll,
    this.onAiSummaryTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 20.sp,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 10.w),
            if (showSeeAll)
              InkWell(
                onTap: onSeeAll,
                child: Text(
                  "allTransaction.seeAll".trns(),
                  style: TextStyle(
                    color: AppColors.profileTextColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: 10.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                '${"productDetails.rating&review".trns()} ($totalReviews)',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.profileTextColor,
                ),
              ),
            ),
            if (showAiSummary) ...[
              SizedBox(width: 12.w),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (showAiSummary) _AiSummaryButton(onTap: onAiSummaryTap),
                ],
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _AiSummaryButton extends StatefulWidget {
  const _AiSummaryButton({this.onTap});

  final VoidCallback? onTap;

  @override
  State<_AiSummaryButton> createState() => _AiSummaryButtonState();
}

class _AiSummaryButtonState extends State<_AiSummaryButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        final shimmerOffset = (_animationController.value * 2) - 1;
        return GestureDetector(
          onTap: widget.onTap,
          child: Container(
            padding: EdgeInsets.all(1.8.r),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.lerp(
                    const Color(0xFF7C3AED),
                    AppColors.primary,
                    _animationController.value,
                  )!,
                  const Color(0xFF0EA5E9),
                  Color.lerp(
                    AppColors.primary,
                    const Color(0xFF7C3AED),
                    _animationController.value,
                  )!,
                ],
                begin: Alignment(-1 + shimmerOffset, -1),
                end: Alignment(1 - shimmerOffset, 1),
              ),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: const Color(0xFF081A27),
                borderRadius: BorderRadius.circular(11.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 22.r,
                    height: 22.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF8B5CF6),
                          Color(0xFF22D3EE),
                          Color(0xFF44F1A6),
                        ],
                      ),
                    ),
                    child: Icon(
                      Icons.auto_awesome_rounded,
                      size: 13.sp,
                      color: AppColors.white,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  ShaderMask(
                    shaderCallback: (bounds) => LinearGradient(
                      colors: const [
                        Color(0xFFE9D5FF),
                        Color(0xFFBAE6FD),
                        Color(0xFFD1FAE5),
                      ],
                      begin: Alignment(-1 + shimmerOffset, 0),
                      end: Alignment(1 - shimmerOffset, 0),
                    ).createShader(bounds),
                    child: Text(
                      'productDetails.aiSummary'.trns(),
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
