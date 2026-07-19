import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/presentation/product_details/widgets/description_section.dart';
import 'package:xanzu/presentation/product_details/widgets/review_section/review_section.dart';

import '../controller/product_details_controller.dart';

class DetailsTabContent extends GetView<ProductDetailsController> {
  const DetailsTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(18.w),
      child: Obx(
        () => controller.selectedTab.value == 0
            ? DescriptionSection()
            : const ReviewSection(),
      ),
    );
  }
}
