import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';

import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/empty_screen/empty_screen.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../controller/referral_list_controller.dart';
import 'referral_list_shimmer.dart';
import 'referral_list_tile.dart';

class ReferralList extends GetView<ReferralListController> {
  const ReferralList({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Obx(() {
        return Column(
          children: [
            CommonHeader(title: "referral.referralList".trns()),

            if (controller.isListLoading.value) ...[
              Expanded(child: ReferralListShimmer()),
            ] else if (controller.referHistory.isEmpty) ...[
              Expanded(
                child: EmptyScreen.empty(
                  title: "empty.referralListEmpty".trns(),
                ),
              ),
            ] else ...[
              Expanded(
                child: ListView.separated(
                  itemCount: controller.referHistory.length,
                  padding: EdgeInsets.all(18.w),
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(height: 14.h);
                  },
                  itemBuilder: (BuildContext context, int index) {
                    final history = controller.referHistory[index];
                    return ReferralListTile(history: history);
                  },
                ),
              ),
            ],
          ],
        );
      }),
    );
  }
}
