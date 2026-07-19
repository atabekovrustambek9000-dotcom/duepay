import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import '../../custom_bottom_navbar/controller/bottom_navbar_controller.dart';
import '../controller/virtual_card_controller.dart';
import '../widgets/apply_for_card.dart';
import '../widgets/card_status_page.dart';
import '../widgets/virtual_card_data_section.dart';
import '../widgets/virtual_card_page_shimmer.dart';

class VirtualCardScreen extends StatelessWidget {
  const VirtualCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<VirtualCardController>();
    return Obx(() {
      return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) async {
          if (didPop) {
            return;
          }
          Get.find<BottomNavController>().currentIndex.value = 0;
        },
        child: CommonPage(
          child: controller.isInitialLoading.value
              ? const VirtualCardPageShimmer()
              : controller.hasCard.value
              ? VirtualCardDataSection(controller: controller)
              : !controller.hasCard.value &&
                    controller.lastCardApplicationStatus.value.isNotEmpty
              ? CardStatusPage(
                  status: controller.lastCardApplicationStatus.value,
                  rejectTitle: controller.rejectionReason.value.isNotEmpty
                      ? controller.rejectionReason.value
                      : null,
                )
              : ApplyForCard(controller: controller),
        ),
      );
    });
  }
}
