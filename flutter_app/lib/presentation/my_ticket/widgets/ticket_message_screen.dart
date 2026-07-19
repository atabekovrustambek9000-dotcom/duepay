import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/utils/constants/image_string.dart';
import '../../../common/widgets/common_header/common_header.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/helper/spin_loader.dart';
import '../controller/my_ticket_controller.dart';
import 'input_area.dart';
import 'message_bubble.dart';
import 'ticket_header.dart';

class TicketMessageScreen extends StatefulWidget {
  final String ticketId;

  const TicketMessageScreen({super.key, required this.ticketId});

  @override
  State<TicketMessageScreen> createState() => _TicketMessageScreenState();
}

class _TicketMessageScreenState extends State<TicketMessageScreen> {
  final MyTicketController controller = Get.find<MyTicketController>();

  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      controller.getMessage(widget.ticketId);
      _initialized = true;
    }
  }

  @override
  void dispose() {
    controller.clearReplyData();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bottomNavBackground,
      body: Obx(() {
        final ticket = controller.messageData.value?.ticket;
        final messages = controller.messageData.value?.messages ?? [];
        final isOpen = controller.messageData.value?.ticket?.status == 'Open';
        return RefreshIndicator(
          onRefresh: () => controller.getMessage(widget.ticketId),
          child: Column(
            children: [
              CommonHeader(
                title: "#${widget.ticketId}",
                color: AppColors.white,
                textAlign: TextAlign.start,
                brightness: Brightness.light,
                trailing: GestureDetector(
                  onTap: () => controller.markAsCompleted(widget.ticketId),
                  child: Container(
                    height: 36.h,
                    width: 36.h,
                    padding: EdgeInsets.all(isOpen ? 5.w : 8.w),
                    decoration: BoxDecoration(
                      color: isOpen ? AppColors.buttonColor : AppColors.error,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Image.asset(
                      isOpen ? AppImages.openIcon : AppImages.closeIcon,
                      color: isOpen ? AppColors.textPrimary : AppColors.white,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              if (controller.loadMessage.value || controller.isClose.value) ...[
                Expanded(child: SpinLoader.loader()),
              ] else ...[
                Expanded(
                  child: Stack(
                    children: [
                      Container(
                        height: Get.size.height,
                        decoration: BoxDecoration(
                          color: AppColors.white.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(30.r),
                            topRight: Radius.circular(30.r),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 17.h,
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: Container(
                          height: Get.size.height,
                          decoration: BoxDecoration(
                            color: AppColors.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(30.r),
                              topRight: Radius.circular(30.r),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 36.h,
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(30.r),
                              topRight: Radius.circular(30.r),
                            ),
                          ),
                          child: SingleChildScrollView(
                            controller: controller.scrollController,
                            child: Column(
                              children: [
                                SizedBox(height: 18.h),
                                TicketHeader(ticket: ticket),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 18.w,
                                  ),
                                  child: ListView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: messages.length,
                                    padding: EdgeInsets.only(
                                      top: 12.h,
                                      bottom: 12.h,
                                    ),
                                    itemBuilder: (_, index) {
                                      final msg = messages[index];
                                      return MessageBubble(
                                        msg: msg,
                                        isAdmin: msg.isAdmin ?? false,
                                        onSwipe: (message) {
                                          controller.setReplyMessage(msg);
                                        },
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                isOpen
                    ? InputArea(
                        controller: controller,
                        ticketId: widget.ticketId,
                      )
                    : const SizedBox.shrink(),
              ],
            ],
          ),
        );
      }),
    );
  }
}
