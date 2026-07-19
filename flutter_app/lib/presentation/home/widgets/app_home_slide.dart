import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/app_section_heading/app_section_heading.dart';
import 'package:xanzu/common/widgets/common_network_image/common_network_image.dart';

import '../../../app/routes/routes.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../controller/home_controller.dart';

class AppHomeSlider extends StatefulWidget {
  const AppHomeSlider({super.key, required this.controller});

  final HomeController controller;

  @override
  State<AppHomeSlider> createState() => _AppHomeSliderState();
}

class _AppHomeSliderState extends State<AppHomeSlider> {
  PageController? _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: widget.controller.currentPageIndex.value,
    );
  }

  @override
  void dispose() {
    _pageController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Column(
        children: [
          AppSectionHeading(text: 'home.specialForYou'.trns()),
          SizedBox(height: 10.h),
          CarouselSlider(
            items: widget.controller.banners
                .map(
                  (banner) => GestureDetector(
                    onTap: () {
                      //  Get.dialog(
                      // CouponDialog(
                      //   coupon: banner,
                      //   controller: widget.controller,
                      // ),
                      //);
                      Get.toNamed(
                        BaseRoute.productTypeScreen,
                        arguments: {
                          'categoryId': banner.categoryId ?? '',
                          'title': banner.name ?? '',
                        },
                      );
                    },
                    child: Center(
                      child: CommonNetworkImage(
                        imageUrl: banner.image ?? '',
                        borderRadius: BorderRadius.circular(14.r),
                      ),
                    ),
                  ),
                )
                .toList(),
            options: CarouselOptions(
              height: 160.h,
              initialPage: widget.controller.currentPageIndex.value,
              onPageChanged: (index, _) =>
                  widget.controller.updatePageIndicator(index),
              autoPlay: true,
              enlargeCenterPage: true,
              viewportFraction: 0.8,
            ),
          ),
        ],
      );
    });
  }
}
