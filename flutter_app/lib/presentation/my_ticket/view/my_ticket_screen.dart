import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import '../../../app/routes/routes.dart';
import '../../../common/widgets/common_button/app_button.dart';
import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/empty_screen/empty_screen.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../controller/my_ticket_controller.dart';
import '../model/ticket_response_model.dart';
import '../widgets/my_ticket_shimmer.dart';
import '../widgets/ticket_message_screen.dart';

class MyTicketScreen extends GetView<MyTicketController> {
  const MyTicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPage(
      child: RefreshIndicator(
        onRefresh: () => controller.loadTicket(),
        child: Obx(() {
          return Column(
            children: [
              CommonHeader(title: 'myTicket.title'.trns()),

              if (controller.isLoading.value) ...[
                const Expanded(child: MyTicketShimmer()),
              ] else if (controller.tickets.isEmpty) ...[
                Expanded(
                  child: EmptyScreen.empty(title: "empty.ticketEmpty".trns()),
                ),
              ] else ...[
                Expanded(child: _ticketList()),
              ],
              _createNewButton(),
            ],
          );
        }),
      ),
    );
  }

  Widget _ticketList() {
    return Obx(() {
      if (controller.tickets.isEmpty) {
        return Center(child: Text('myTicket.noTicketsYet'.trns()));
      }

      return ListView.separated(
        padding: EdgeInsets.all(18.w),
        itemBuilder: (_, index) {
          final Ticket t = controller.tickets[index];
          return _ticketCard(t);
        },
        separatorBuilder: (_, _) => SizedBox(height: 20.h),
        itemCount: controller.tickets.length,
      );
    });
  }

  Widget _ticketCard(Ticket? ticket) {
    return InkWell(
      borderRadius: BorderRadius.circular(12.r),
      onTap: () => Get.to(
        () => TicketMessageScreen(ticketId: ticket?.uuid?.toString() ?? ''),
      ),
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                color: AppColors.background,
              ),
              child: Row(
                children: [
                  /// Status Badge
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 5.h,
                    ),
                    decoration: BoxDecoration(
                      color: ticket?.status == "Closed"
                          ? AppColors.error
                          : AppColors.ticketBtn,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      ticket?.status ?? '',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: ticket?.status == "Closed"
                            ? AppColors.white
                            : AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RichText(
                  text: TextSpan(
                    text: "myTicket.ticketID".trns(),
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.profileTextColor,
                      fontWeight: FontWeight.w400,
                    ),
                    children: [
                      TextSpan(
                        text: "(${ticket?.uuid ?? ''})",
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),

                Text(
                  ticket?.lastReply ?? '',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.profileTextColor,
                  ),
                ),
              ],
            ),

            SizedBox(height: 8.h),
            Row(
              children: [
                Expanded(
                  child: Text(
                    ticket?.title ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),

                SizedBox(width: 12.w),

                Container(
                  height: 30.h,
                  width: 30.w,
                  decoration: BoxDecoration(
                    color: AppColors.ticketBtn,
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: const Icon(
                    Icons.remove_red_eye_outlined,
                    color: AppColors.textPrimary,
                    size: 20,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _createNewButton() {
    return Padding(
      padding: EdgeInsets.only(
        left: 18.w,
        right: 18.w,
        bottom: 30.h,
        top: 12.h,
      ),
      child: AppButton(
        text: 'myTicket.createNewTicketButton'.trns(),
        onPressed: () {
          controller.clearNewTicketData();
          Get.toNamed(BaseRoute.createNewTicket);
        },
      ),
    );
  }
}
