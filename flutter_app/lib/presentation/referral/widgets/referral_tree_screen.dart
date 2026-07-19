import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/state_manager.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';

import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/empty_screen/empty_screen.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../controller/freferral_tree_controller.dart';
import 'referral_tile.dart';
import 'referral_tree_shimmer.dart';

class ReferralTreeScreen extends GetView<ReferralTreeController> {
  const ReferralTreeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: Obx(() {
        return Column(
          children: [
            CommonHeader(title: "referral.referralTreeButton".trns()),
            SizedBox(height: 12.h),
            if (controller.isTreeLoading.value) ...[
              Expanded(child: ReferralTreeShimmer()),
            ] else if (controller.tree.isEmpty) ...[
              Expanded(
                child: EmptyScreen.empty(
                  title: "empty.referralTreeEmpty".trns(),
                ),
              ),
            ] else ...[
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.all(18.0.w),
                    child: Column(
                      children: [..._buildTree(controller.tree, 0)],
                    ),
                  ),
                ),
              ),
            ],
          ],
        );
      }),
    );
  }

  List<Widget> _buildTree(List list, int level) {
    List<Widget> widgets = [];

    for (var i = 0; i < list.length; i++) {
      final node = list[i];
      final index = node.hashCode;

      widgets.add(
        ReferralTile(
          node: node,
          isExpanded: controller.expanded.contains(index),
          isRoot: level == 0,
          onTap: node.referrals.isNotEmpty
              ? () => controller.toggle(index)
              : null,
          level: level,
          isLastChild: i == list.length - 1,
        ),
      );

      if (controller.expanded.contains(index) && node.referrals.isNotEmpty) {
        widgets.addAll(_buildTree(node.referrals, level + 1));
      }
    }

    return widgets;
  }
}
