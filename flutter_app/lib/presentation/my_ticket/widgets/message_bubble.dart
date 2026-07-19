import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../model/ticket_message_response_model.dart';
import 'message_attachment.dart';

class MessageBubble extends StatefulWidget {
  final Message msg;
  final bool isAdmin;
  final Function(Message) onSwipe;

  const MessageBubble({
    super.key,
    required this.msg,
    required this.isAdmin,
    required this.onSwipe,
  });

  @override
  State<MessageBubble> createState() => _MessageBubbleState();
}

class _MessageBubbleState extends State<MessageBubble>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _animation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset(widget.isAdmin ? 0.2 : -0.2, 0.0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onHorizontalDragUpdate(DragUpdateDetails details) {
    if (widget.isAdmin && details.primaryDelta! > 0) {
      _controller.value += details.primaryDelta! / (Get.width * 0.5);
    } else if (!widget.isAdmin && details.primaryDelta! < 0) {
      _controller.value -= details.primaryDelta! / (Get.width * 0.5);
    }
  }

  void _onHorizontalDragEnd(DragEndDetails details) {
    if (_controller.value > 0.4) {
      widget.onSwipe(widget.msg);
    }
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final bool hasAttachment =
        widget.msg.attachments != null && widget.msg.attachments!.isNotEmpty;
    return GestureDetector(
      onHorizontalDragUpdate: _onHorizontalDragUpdate,
      onHorizontalDragEnd: _onHorizontalDragEnd,
      child: SlideTransition(
        position: _animation,
        child: Stack(
          alignment: widget.isAdmin
              ? Alignment.centerLeft
              : Alignment.centerRight,
          children: [
            Row(
              mainAxisAlignment: widget.isAdmin
                  ? MainAxisAlignment.start
                  : MainAxisAlignment.end,
              children: [
                Flexible(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 6.h),
                    child: _messageContent(context, hasAttachment),
                  ),
                ),
              ],
            ),
            // Reply icon that appears during the swipe
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Positioned(
                  left: widget.isAdmin ? 15.w : null,
                  right: !widget.isAdmin ? 15.w : null,
                  child: Transform.scale(
                    scale: min(_controller.value * 2, 1.0),
                    child: Opacity(
                      opacity: min(_controller.value * 2, 1.0),
                      child: Icon(Icons.reply, color: AppColors.textPrimary60),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _messageContent(BuildContext context, bool hasAttachment) {
    final parent = widget.msg.parent;

    if (parent == null) {
      return _bubble(context, hasAttachment);
    }

    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: Get.width * 0.75),
      child: Column(
        crossAxisAlignment: widget.isAdmin
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.end,
        children: [
          _ReplyContextLabel(
            isAdmin: widget.isAdmin,
            parentIsAdmin: parent.isAdmin ?? false,
          ),
          SizedBox(height: 6.h),
          ParentMessagePreview(parent: parent, isAdmin: widget.isAdmin),
          Transform.translate(
            offset: Offset(0, -10.h),
            child: _bubble(context, hasAttachment),
          ),
        ],
      ),
    );
  }

  Widget _bubble(BuildContext context, bool hasAttachment) {
    return Container(
      constraints: BoxConstraints(maxWidth: Get.width * 0.75),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: widget.isAdmin ? AppColors.background : AppColors.ticketBtn,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(18.r),
          topRight: Radius.circular(18.r),
          bottomLeft: Radius.circular(widget.isAdmin ? 4.r : 18.r),
          bottomRight: Radius.circular(widget.isAdmin ? 18.r : 4.r),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// MESSAGE TEXT
          if (widget.msg.message != null && widget.msg.message!.isNotEmpty)
            Text(
              widget.msg.message ?? '',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
            ),

          /// ATTACHMENTS
          if (hasAttachment) ...[
            SizedBox(height: 8.h),
            Text(
              "myTicket.messageScreen.attachment".trns(),
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.arrowColor,
              ),
            ),
            SizedBox(height: 4.h),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: widget.msg.attachments!
                  .map((a) => MessageAttachmentsRow(attachments: a.toString()))
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}

class _ReplyContextLabel extends StatelessWidget {
  const _ReplyContextLabel({
    required this.isAdmin,
    required this.parentIsAdmin,
  });

  final bool isAdmin;
  final bool parentIsAdmin;

  @override
  Widget build(BuildContext context) {
    final sender = isAdmin ? 'Support Team' : 'You';
    final parentSender = parentIsAdmin ? 'Support Team' : 'You';

    return Column(
      children: [
        SizedBox(height: 6.h),
        Row(
          mainAxisAlignment: isAdmin
              ? MainAxisAlignment.start
              : MainAxisAlignment.end,
          children: [
            Icon(
              Icons.reply,
              size: 16.sp,
              color: AppColors.textfieldLevelColor,
            ),
            SizedBox(width: 5.w),
            Flexible(
              child: RichText(
                textAlign: isAdmin ? TextAlign.start : TextAlign.end,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary60,
                  ),
                  children: [
                    TextSpan(
                      text: '$sender replied to ',
                      style: TextStyle(
                        color: AppColors.textfieldLevelColor,
                        fontWeight: FontWeight.w400,
                        fontSize: 12.sp,
                      ),
                    ),
                    TextSpan(
                      text: parentSender,
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 13.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class ParentMessagePreview extends StatelessWidget {
  final Message parent;
  final bool isAdmin;

  const ParentMessagePreview({
    super.key,
    required this.parent,
    required this.isAdmin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxWidth: Get.width * 0.75),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(18.r),
          topRight: Radius.circular(18.r),
          bottomLeft: Radius.circular(isAdmin ? 0.r : 0.r),
          bottomRight: Radius.circular(isAdmin ? 0.r : 0.r),
        ),
      ),
      child: Column(
        children: [
          Text(
            _previewText,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              height: 1.35,
            ),
          ),
          SizedBox(height: 6.h),
        ],
      ),
    );
  }

  String get _previewText {
    final message = parent.message?.trim() ?? '';
    if (message.isNotEmpty) {
      return message;
    }
    return 'Attachment';
  }
}
