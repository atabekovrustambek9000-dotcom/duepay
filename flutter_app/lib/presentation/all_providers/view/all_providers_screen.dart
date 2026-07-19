import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';
import 'package:xanzu/common/widgets/common_network_image/common_network_image.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';

import '../../../app/routes/routes.dart';
import '../../../common/widgets/empty_screen/empty_screen.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../controller/all_providers_controller.dart';
import '../widgets/all_provider_shimmer.dart';

class AllProvidersScreen extends GetView<AllProvidersController> {
  const AllProvidersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        await controller.loadAllProviders();
      },
      child: CommonPage(
        child: Column(
          children: [
            CommonHeader(title: 'home.allProvider'.trns()),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return AllProviderShimmer();
                }

                if (controller.allProviders.isEmpty) {
                  return EmptyScreen.empty(title: 'home.providerEmpty'.trns());
                }
                return ListView.separated(
                  itemCount: controller.allProviders.length,
                  padding: EdgeInsets.all(18.0.w),
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(height: 14.h);
                  },
                  itemBuilder: (BuildContext context, int index) {
                    final provider = controller.allProviders[index];
                    return Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 18.h,
                      ),

                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 36.w,
                            decoration: BoxDecoration(
                              color: AppColors.background,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: CommonNetworkImage(
                              imageUrl: provider.image ?? '',
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: Text(
                              provider.name ?? '',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () => Get.toNamed(
                              BaseRoute.providerDetails,
                              arguments: {'providerId': provider.id},
                            ),
                            child: Text(
                              "home.sideMenu.allProduct".trns(),
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
