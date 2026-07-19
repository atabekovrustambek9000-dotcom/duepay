import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/presentation/my_ticket/model/ticket_message_response_model.dart';

import '../../../utils/constants/app_colors.dart';
import 'message_attachment.dart';

class TicketHeader extends StatelessWidget {
  final MessageTicket? ticket;
  const TicketHeader({super.key, this.ticket});

  @override
  Widget build(BuildContext context) {
    if (ticket == null) return const SizedBox.shrink();
    return Align(
      alignment: Alignment.topRight,
      child: Container(
        constraints: BoxConstraints(maxWidth: Get.width * 0.75),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        margin: EdgeInsets.symmetric(horizontal: 18.w),
        decoration: BoxDecoration(
          color: AppColors.ticketBtn,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(18.r),
            topRight: Radius.circular(18.r),
            bottomLeft: Radius.circular(18.r),
            bottomRight: Radius.circular(4.r),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              ticket!.message ?? '',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 8.h),
            if (ticket?.attachments != null)
              ...List.generate(
                ticket?.attachments?.length ?? 0,
                (index) => MessageAttachmentsRow(
                  attachments: ticket?.attachments?[index].toString() ?? '',
                ),
              ),
          ],
        ),
      ),
    );
  }
}
