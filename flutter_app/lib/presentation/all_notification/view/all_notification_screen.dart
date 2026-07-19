import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_header/common_header.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';

import '../../../common/widgets/empty_screen/empty_screen.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/helper/spin_loader.dart';
import '../controller/all_notification_controller.dart';
import '../widgets/all_notification_shimmer.dart';
import '../widgets/notification_item.dart';

class AllNotificationScreen extends GetView<AllNotificationController> {
  const AllNotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => CommonPage(
        child: Column(
          children: [
            CommonHeader(
              title: "dashboard.notification".trns(),
              scrollElevation: 1,
            ),
            if (controller.isLoading.value) ...[
              const Expanded(child: AllNotificationShimmer()),
            ] else if (controller.allNotifications.isEmpty) ...[
              Expanded(
                child: EmptyScreen.empty(
                  title: "empty.notificationEmpty".trns(),
                ),
              ),
            ] else ...[
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () => controller.loadNotifications(),
                  child: CustomScrollView(
                    controller: controller.scrollController,
                    slivers: <Widget>[
                      SliverPadding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 18.w,
                          vertical: 18.h,
                        ),
                        sliver: SliverList.builder(
                          itemCount: controller.allNotifications.length,
                          itemBuilder: (context, index) {
                            final item = controller.allNotifications[index];
                            return Padding(
                              padding: EdgeInsets.only(bottom: 18.h),
                              child: GestureDetector(
                                onTap: () => item.isRead == false
                                    ? controller.loadMarkAllAsReadNotifications(
                                        id: item.id.toString(),
                                      )
                                    : null,
                                child: NotificationItem(item: item),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              controller.isMoreLoading.value
                  ? SpinLoader.loader(size: 40.sp)
                  : const SizedBox.shrink(),
            ],
          ],
        ),
      ),
    );
  }
}
