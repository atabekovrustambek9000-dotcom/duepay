import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/common_page/common_page.dart';
import '../../../common/widgets/empty_screen/empty_screen.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../controller/kyc_history_controller.dart';
import 'history_card.dart';
import 'kyc_details_screen.dart';
import 'kyc_history_shimmer.dart';

class KycHistoryScreen extends GetView<KycHistoryController> {
  const KycHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Obx(
        () => Column(
          children: [
            CommonHeader(title: "empty.kycVeri".trns()),
            if (controller.isLoading.value) ...[
              Expanded(child: KycHistoryShimmer()),
            ] else if (controller.kycHistoryList.isEmpty) ...[
              Expanded(
                child: EmptyScreen.empty(title: "empty.kycHistoryEmpty".trns()),
              ),
            ] else ...[
              Expanded(
                child: ListView.separated(
                  itemCount: controller.kycHistoryList.length,
                  padding: EdgeInsets.symmetric(
                    horizontal: 18.w,
                    vertical: 30.h,
                  ),
                  separatorBuilder: (_, _) => SizedBox(height: 20.h),
                  itemBuilder: (BuildContext context, int index) {
                    final kycItem = controller.kycHistoryList[index];

                    return KycHistoryCard(
                      item: kycItem,
                      onTap: () => Get.to(
                        () => KycDetailsScreen(
                          item: kycItem,
                          status: kycItem.status ?? '',
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
