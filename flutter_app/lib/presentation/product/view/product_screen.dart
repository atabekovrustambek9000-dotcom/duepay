import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/app_section_heading/app_section_heading.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';

import '../../../common/controller/search_filter_controller/search_filter_controller.dart';
import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/empty_screen/empty_screen.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../common/widgets/common_search_bar/common_search_bar.dart';
import '../controller/product_controller.dart';
import '../model/product_response_model.dart';
import '../widgets/product_horizontal_list.dart';
import '../widgets/product_shimmer.dart';

class ProductScreen extends GetView<ProductController> {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Obx(
        () => Column(
          children: [
            CommonHeader(title: "home.product".trns(), scrollElevation: 1),
            if (controller.isLoading.value) ...[
              Expanded(child: ProductShimmer()),
            ] else if (controller.isEmpty) ...[
              Expanded(
                child: EmptyScreen.empty(title: "empty.productEmpty".trns()),
              ),
            ] else ...[
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    controller.loadProductSections();
                  },
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(height: 20.h),
                        CommonSearchBar(
                          controller: Get.find<SearchFilterController>(),
                        ),
                        SizedBox(height: 20.h),

                        _buildSection(
                          title: 'home.latestProduct'.trns(),
                          type: ProductListType.latest,
                          products: controller.latestProducts,
                        ),
                        _buildSection(
                          title: 'home.popularProduct'.trns(),
                          type: ProductListType.popular,
                          products: controller.popularProducts,
                        ),
                        _buildSection(
                          title: 'home.discountedProduct'.trns(),
                          type: ProductListType.discounted,
                          products: controller.discountedProducts,
                        ),
                        SizedBox(height: 30.h),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required ProductListType type,
    required List<Listing> products,
  }) {
    if (products.isEmpty) return const SizedBox.shrink();
    return Column(
      children: [
        AppSectionHeading(
          text: title,
          onPressed: () => controller.onSeeAll(type),
        ),
        SizedBox(height: 16.h),
        ProductHorizontalList(products: products),
        SizedBox(height: 20.h),
      ],
    );
  }
}
