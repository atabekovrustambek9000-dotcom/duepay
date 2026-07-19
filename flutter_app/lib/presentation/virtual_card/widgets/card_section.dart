import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_network_image/common_network_image.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/image_string.dart';
import '../controller/virtual_card_controller.dart';
import '../model/card_transaction_response_model.dart';

class CardSection extends StatefulWidget {
  const CardSection({super.key, required this.controller});

  final VirtualCardController controller;

  @override
  State<CardSection> createState() => _CardSectionState();
}

class _CardSectionState extends State<CardSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flipController;

  @override
  void initState() {
    super.initState();
    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  void _toggleCard() {
    if (_flipController.isAnimating) return;

    if (_flipController.isCompleted) {
      _flipController.reverse();
    } else {
      _flipController.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(18.0.r),
      child: GestureDetector(
        onTap: _toggleCard,
        child: Obx(() {
          final logoUrl = widget.controller.settingsController.siteLogo.value;
          final cardDetails = widget.controller.cardDetails.value;
          final cardInfo = widget.controller.cardInfo.value;
          final currencySymbol =
              widget.controller.settingsController.currencySymbol.value;
          return AnimatedBuilder(
            animation: _flipController,
            builder: (context, _) {
              final value = _flipController.value;
              final showFront = value < 0.5;
              final angle = showFront ? math.pi * value : math.pi * (value - 1);

              return Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001)
                  ..rotateY(angle),
                child: showFront
                    ? _buildFrontCard(
                        logoUrl,
                        cardDetails,
                        true,
                        currencySymbol,
                      )
                    : _buildBackCard(
                        logoUrl,
                        cardInfo,
                        false,
                        widget.controller,
                      ),
              );
            },
          );
        }),
      ),
    );
  }

  Widget _buildCardBase({
    required String logoUrl,
    required List<Widget> children,
    required bool isFront,
  }) {
    return Stack(
      children: [
        Image.asset(
          isFront ? AppImages.virtualCardFrontBg : AppImages.virtualCardBackBg,
          fit: BoxFit.contain,
          height: 207.h,
          width: 339.w,
        ),
        Positioned(
          left: 18.w,
          right: 18.w,
          top: 40.h,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CommonNetworkImage(
                imageUrl: logoUrl,
                height: 18.h,
                color: AppColors.creditCardColor,
              ),
              SizedBox(height: 14.h),
              isFront
                  ? Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 2.h,
                        horizontal: 9.w,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.creditCardColor,
                        borderRadius: BorderRadius.circular(22.r),
                      ),
                      child: Text(
                        'virtualCard.tapDetails'.trns(),
                        style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.white,
                        ),
                      ),
                    )
                  : SizedBox.shrink(),
            ],
          ),
        ),
        ...children,
      ],
    );
  }

  Widget _buildFrontCard(
    String logoUrl,
    CreditBalance cardDetails,
    bool isFront,
    String currencySymbol,
  ) {
    return _buildCardBase(
      logoUrl: logoUrl,
      isFront: isFront,
      children: [
        Positioned(
          left: 18.w,
          right: 18.w,
          top: 130.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'virtualCard.totalBalance'.trns(),
                    style: TextStyle(
                      color: AppColors.cardTextColor,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    cardDetails.creditLimitAmount ?? "0.00",
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'virtualCard.availableBalance'.trns(),
                    style: TextStyle(
                      color: AppColors.cardTextColor,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    cardDetails.remainingCreditLimitAmount ?? "0.00",
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBackCard(
    String logoUrl,
    Cards card,
    bool isFront,
    VirtualCardController controller,
  ) {
    return _buildCardBase(
      logoUrl: logoUrl,
      isFront: isFront,
      children: [
        Positioned(
          left: 18.w,
          right: 18.w,
          top: 90.h,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _CardDetail(
                label: 'virtualCard.cardNumber'.trns(),
                value: _formatCardNumber(card.cardNumber, card.lastFourDigits),
                showCopyIcon: true,
                onTap: () {
                  controller.copyToClipboard(
                    _formatCardNumber(card.cardNumber, card.lastFourDigits),
                  );
                },
              ),
              SizedBox(height: 12.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _CardDetail(
                    label: 'virtualCard.cvv'.trns(),
                    value: card.cvv ?? '---',
                    showCopyIcon: true,
                    onTap: () {
                      controller.copyToClipboard(card.cvv ?? '');
                    },
                  ),
                  _CardDetail(
                    label: 'virtualCard.validThru'.trns(),
                    value: _formatExpiry(
                      card.expirationMonth,
                      card.expirationYear,
                    ),

                    crossAxisAlignment: CrossAxisAlignment.end,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatCardNumber(String? cardNumber, String? lastFourDigits) {
    final number = cardNumber?.replaceAll(' ', '').trim();
    if (number == null || number.isEmpty) {
      final lastFour = lastFourDigits?.trim();
      return lastFour == null || lastFour.isEmpty
          ? '---- ---- ---- ----'
          : '**** **** **** $lastFour';
    }

    final buffer = StringBuffer();
    for (var i = 0; i < number.length; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(number[i]);
    }
    return buffer.toString();
  }

  String _formatExpiry(int? month, int? year) {
    if (month == null || year == null) return '--/--';

    final formattedMonth = month.toString().padLeft(2, '0');
    final formattedYear = (year % 100).toString().padLeft(2, '0');
    return '$formattedMonth/$formattedYear';
  }
}

class _CardDetail extends StatelessWidget {
  const _CardDetail({
    required this.label,
    required this.value,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.onTap,
    this.showCopyIcon = false,
  });

  final String label;
  final String value;
  final CrossAxisAlignment crossAxisAlignment;
  final bool showCopyIcon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: crossAxisAlignment,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.cardTextColor,
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
          ),
        ),

        Row(
          children: [
            Text(
              value,
              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
            ),
            SizedBox(width: 10.w),
            if (showCopyIcon)
              GestureDetector(
                onTap: onTap,
                child: Icon(
                  Icons.copy,
                  color: AppColors.textPrimary,
                  size: 18.r,
                ),
              ),
          ],
        ),
      ],
    );
  }
}
