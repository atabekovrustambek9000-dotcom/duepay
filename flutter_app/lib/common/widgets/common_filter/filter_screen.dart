import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_filter/price_range.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../../common/controller/search_filter_controller/search_filter_controller.dart';
import '../../../common/widgets/app_section_heading/app_section_heading.dart';
import '../../../common/widgets/common_button/app_button.dart';
import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/common_page/common_page.dart';
import '../common_search_bar/search_screen.dart';
import '../../../utils/constants/app_colors.dart';
import '../../model/common_filter_response_model.dart';

class FilterScreen extends StatelessWidget {
  const FilterScreen({
    super.key,
    required this.controller,
    this.fromSearch = false,
  });

  final SearchFilterController controller;
  final bool fromSearch;

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Column(
        children: [
          CommonHeader(
            title: "home.filter".trns(),
            scrollElevation: 1,
            trailing: TextButton(
              onPressed: controller.clearAll,
              child: Text(
                'home.clear'.trns(),
                style: TextStyle(fontSize: 15.sp, color: AppColors.textPrimary),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Obx(
                () => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20.h),
                    AppSectionHeading(
                      text: "home.category".trns(),
                      leftPadding: 0,
                    ),
                    SizedBox(height: 12.h),
                    _buildCategoryChips(controller),
                    if (controller.subCategories.isNotEmpty) ...[
                      SizedBox(height: 20.h),
                      AppSectionHeading(
                        text: "home.subcategory".trns(),
                        leftPadding: 0,
                      ),
                      SizedBox(height: 12.h),
                      _buildSubCategoryChips(controller),
                    ],
                    SizedBox(height: 20.h),
                    AppSectionHeading(
                      text: "home.brand".trns(),
                      leftPadding: 0,
                    ),
                    SizedBox(height: 12.h),
                    _buildBrandChips(controller),
                    SizedBox(height: 20.h),
                    AppSectionHeading(
                      text: "home.provider".trns(),
                      leftPadding: 0,
                    ),
                    SizedBox(height: 12.h),
                    _buildProviderChips(controller),
                    FilterPriceRange(controller: controller),
                    SizedBox(height: 30.h),
                    AppButton(
                      text: "home.search".trns(),
                      onPressed: () {
                        controller.startSearch();
                        if (fromSearch) {
                          Get.back();
                        } else {
                          Get.off(() => const SearchScreen());
                        }
                      },
                    ),
                    SizedBox(height: 30.h),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChips(SearchFilterController controller) {
    return _buildBrandListChips(
      items: controller.categories,
      selectedId: controller.selectedCategoryId.value,
      onSelect: controller.selectCategory,
    );
  }

  Widget _buildSubCategoryChips(SearchFilterController controller) {
    return _buildBrandListChips(
      items: controller.subCategories,
      selectedId: controller.selectedSubCategoryId.value,
      onSelect: controller.selectSubCategory,
    );
  }

  Widget _buildBrandChips(SearchFilterController controller) {
    return _buildBrandListChips(
      items: controller.brands,
      selectedId: controller.selectedBrandId.value,
      onSelect: controller.selectBrand,
    );
  }

  Widget _buildProviderChips(SearchFilterController controller) {
    return _buildProviderListChips(
      items: controller.providers,
      selectedId: controller.selectedProviderId.value,
      onSelect: controller.selectProvider,
    );
  }

  Widget _buildBrandListChips({
    required List<Brand> items,
    required int selectedId,
    required void Function(int) onSelect,
  }) {
    return Wrap(
      spacing: 12.w,
      runSpacing: 12.h,
      children: [
        _chip(
          label: 'filterScreen.all'.trns(),
          isSelected: selectedId == 0,
          onTap: () => onSelect(0),
        ),
        ...items.map(
          (item) => _chip(
            label: item.name ?? '',
            isSelected: selectedId == (item.id ?? 0),
            onTap: () => onSelect(item.id ?? 0),
          ),
        ),
      ],
    );
  }

  Widget _buildProviderListChips({
    required List<Provider> items,
    required int selectedId,
    required void Function(int) onSelect,
  }) {
    return Wrap(
      spacing: 12.w,
      runSpacing: 12.h,
      children: [
        _chip(
          label: 'filterScreen.all'.trns(),
          isSelected: selectedId == 0,
          onTap: () => onSelect(0),
        ),
        ...items.map(
          (item) => _chip(
            label: item.name ?? '',
            isSelected: selectedId == (item.id ?? 0),
            onTap: () => onSelect(item.id ?? 0),
          ),
        ),
      ],
    );
  }

  Widget _chip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.transparent,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.disableColor,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
