import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../utils/constants/image_string.dart';
import '../../controller/search_filter_controller/search_filter_controller.dart';

class AiSearchButton extends StatefulWidget {
  const AiSearchButton({super.key, required this.controller});

  final SearchFilterController controller;

  @override
  State<AiSearchButton> createState() => AiSearchButtonState();
}

class AiSearchButtonState extends State<AiSearchButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isAiMode = widget.controller.isAiSearchMode.value;

      if (isAiMode) {
        _animationController.repeat();
      } else {
        _animationController.stop();
        _animationController.value = 0;
      }

      return AnimatedScale(
        scale: isAiMode ? 1.04 : 1.0,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0, end: isAiMode ? 1 : 0),
          duration: const Duration(milliseconds: 320),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) {
            return AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                final rotation = _animationController.value * 6.283185307179586;

                return Container(
                  height: 32.h,
                  width: 32.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(11.r),
                    gradient: SweepGradient(
                      transform: GradientRotation(rotation),
                      colors: [
                        Color.lerp(
                          Colors.transparent,
                          const Color(0x338B5CF6),
                          value,
                        )!,
                        Color.lerp(
                          Colors.transparent,
                          const Color(0x3322D3EE),
                          value,
                        )!,
                        Color.lerp(
                          Colors.transparent,
                          const Color(0x2E6EE7B7),
                          value,
                        )!,
                        Color.lerp(
                          Colors.transparent,
                          const Color(0x338B5CF6),
                          value,
                        )!,
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Color.lerp(
                          Colors.transparent,
                          const Color(0x2622D3EE),
                          value,
                        )!,
                        blurRadius: 14,
                        spreadRadius: 1,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Container(
                    height: 32.h,
                    width: 32.h,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Color.lerp(
                        Colors.transparent,
                        const Color(0x12FFFFFF),
                        value,
                      ),
                      borderRadius: BorderRadius.circular(11.r),
                    ),
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 180),
                      opacity: isAiMode ? 1 : 0.8,
                      child: Image.asset(
                        AppImages.aiSearchIcon,
                        height: 24.h,
                        width: 24.w,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      );
    });
  }
}
