import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_search_bar/ai_search_button.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../controller/search_filter_controller/search_filter_controller.dart';
import '../common_filter/filter_screen.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import 'search_screen.dart';

class CommonSearchBar extends StatelessWidget {
  const CommonSearchBar({
    super.key,
    required this.controller,
    this.enableRedirect = true,
    this.autofocus = false,
    this.onFilterTap,
  });

  final SearchFilterController controller;
  final bool enableRedirect;
  final bool autofocus;
  final VoidCallback? onFilterTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w),
      child: Row(
        children: [
          /// SEARCH FIELD
          Expanded(
            child: Obx(
              () => GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (enableRedirect) {
                    controller.activateNormalSearchMode();
                    Get.to(
                      () => const SearchScreen(),
                      transition: Transition.fadeIn,
                    );
                  } else {
                    controller.searchFocusNode.requestFocus();
                  }
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  height: 48.h,
                  padding: EdgeInsets.only(left: 14.w, right: 10.w),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(14.r),
                    border: Border.all(
                      color: controller.isSearchFocused.value
                          ? AppColors.primary
                          : Colors.transparent,
                      width: 1.2,
                    ),
                    boxShadow: controller.isSearchFocused.value
                        ? [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.1),
                              blurRadius: 5,
                              spreadRadius: 1,
                            ),
                          ]
                        : [],
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        AppImages.search,
                        height: 18.h,
                        width: 18.w,
                        colorFilter: ColorFilter.mode(
                          controller.isSearchFocused.value
                              ? AppColors.primary
                              : AppColors.textPrimary,
                          BlendMode.srcIn,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: enableRedirect
                            ? Text(
                                controller.isAiSearchMode.value
                                    ? 'home.searchAiProduct'.trns()
                                    : 'home.searchProduct'.trns(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: AppColors.textfieldHintColor,
                                  fontSize: 14.sp,
                                ),
                              )
                            : TextField(
                                controller: controller.searchController,
                                focusNode: controller.searchFocusNode,
                                autofocus: autofocus,
                                onChanged: controller.onSearchChanged,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: AppColors.textPrimary,
                                ),
                                decoration: InputDecoration(
                                  hintText: controller.isAiSearchMode.value
                                      ? 'home.searchAiProduct'.trns()
                                      : 'home.searchProduct'.trns(),
                                  hintStyle: TextStyle(
                                    color: AppColors.textfieldHintColor,
                                    fontSize: 14.sp,
                                  ),
                                  border: InputBorder.none,
                                  isDense: true,
                                ),
                              ),
                      ),
                      SizedBox(width: 8.w),
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          controller.activateAiSearchMode();
                          if (enableRedirect) {
                            Get.to(
                              () => const SearchScreen(),
                              transition: Transition.fadeIn,
                              duration: const Duration(milliseconds: 300),
                            );
                          } else {
                            controller.searchFocusNode.requestFocus();
                          }
                        },
                        child: AiSearchButton(controller: controller),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SizedBox(width: 10.w),

          GestureDetector(
            onTap:
                onFilterTap ??
                () => Get.to(() => FilterScreen(controller: controller)),
            child: Container(
              height: 48.h,
              width: 48.h,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Center(
                child: SvgPicture.asset(
                  AppImages.filterIcon,
                  height: 20.h,
                  width: 20.w,
                  fit: BoxFit.contain,
                  colorFilter: ColorFilter.mode(
                    AppColors.arrowColor,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
