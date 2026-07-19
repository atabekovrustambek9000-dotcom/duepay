import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import '../controller/my_ticket_controller.dart';
import '../model/ticket_message_response_model.dart';
import 'picked_file_preview.dart';

class InputArea extends StatelessWidget {
  final MyTicketController controller;
  final String ticketId;

  const InputArea({
    super.key,
    required this.controller,
    required this.ticketId,
  });

  @override
  Widget build(BuildContext context) {
    final isOpen = controller.messageData.value?.ticket?.status == 'Open';

    return Container(
      color: AppColors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(
            () => AnimatedSize(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeIn,
              child: controller.repliedMessage.value == null
                  ? const SizedBox.shrink()
                  : _ReplyPreview(
                      message: controller.repliedMessage.value!,
                      onCancel: controller.cancelReply,
                    ),
            ),
          ),
          PickedFilesPreview(controller: controller),
          Container(
            padding: EdgeInsets.only(
              left: 16.w,
              right: 16.w,
              bottom: 25.h,
              top: 10.h,
            ),
            color: AppColors.white,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 13.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(44.r),
                    ),
                    child: Row(
                      children: [
                        /// Emoji Icon
                        SvgPicture.asset(
                          AppImages.emojiIcon,
                          height: 18.h,
                          width: 18.w,
                        ),

                        SizedBox(width: 8.w),

                        /// Text Field
                        Expanded(
                          child: TextFormField(
                            focusNode: controller.replyFocusNode,
                            controller: controller.replyController,
                            minLines: 1,
                            maxLines: 4,
                            enabled: isOpen,
                            decoration: InputDecoration(
                              hintText: "myTicket.messageScreen.message".trns(),
                              hintStyle: TextStyle(
                                fontSize: 14.sp,
                                color: AppColors.fieldBorderColor,
                              ),
                              border: InputBorder.none,
                              isDense: true,
                            ),
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),

                        /// Attachment Icon
                        GestureDetector(
                          onTap: isOpen ? controller.pickReplyFile : null,
                          child: SvgPicture.asset(
                            AppImages.supportFileIcon,
                            height: 18.h,
                            width: 18.w,
                          ),
                        ),

                        /// Camera Icon
                        GestureDetector(
                          onTap: isOpen
                              ? controller.pickReplyImageFromCamera
                              : null,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8.w),
                            child: SvgPicture.asset(
                              AppImages.supportCameraIcon,
                              height: 18.h,
                              width: 18.w,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(width: 10.w),

                /// SEND BUTTON
                if (isOpen)
                  Obx(
                    () => GestureDetector(
                      onTap: controller.isSending.value
                          ? null
                          : () => controller.sendReply(ticketId),
                      child: Container(
                        height: 44.h,
                        width: 44.h,
                        decoration: const BoxDecoration(
                          color: AppColors.primary, // WhatsApp green
                          shape: BoxShape.circle,
                        ),
                        child: controller.isSending.value
                            ? Padding(
                                padding: EdgeInsets.all(14.w),
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.black,
                                ),
                              )
                            : Center(
                                child: SvgPicture.asset(
                                  AppImages.sendIcon,
                                  height: 17.h,
                                  width: 17.w,
                                  fit: BoxFit.contain,
                                ),
                              ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReplyPreview extends StatelessWidget {
  final Message message;
  final VoidCallback onCancel;

  const _ReplyPreview({required this.message, required this.onCancel});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(8.r),
        border: const Border(
          left: BorderSide(color: AppColors.ticketBtn, width: 4),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              message.message ?? '',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: AppColors.textPrimary, fontSize: 14.sp),
            ),
          ),
          IconButton(
            icon: Icon(Icons.close, color: AppColors.textPrimary60),
            onPressed: onCancel,
          ),
        ],
      ),
    );
  }
}
