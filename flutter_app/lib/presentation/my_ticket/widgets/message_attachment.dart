import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../utils/constants/app_colors.dart';

class MessageAttachmentsRow extends StatelessWidget {
  final String attachments;
  const MessageAttachmentsRow({super.key, required this.attachments});

  bool _isImage(String? url) {
    if (url == null) return false;
    final l = url.toLowerCase();
    return l.endsWith('.png') ||
        l.endsWith('.jpg') ||
        l.endsWith('.jpeg') ||
        l.endsWith('.gif') ||
        l.contains('image');
  }

  @override
  Widget build(BuildContext context) {
    final isImage = _isImage(attachments);
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: isImage
          ? GestureDetector(
              onTap: () {
                Get.dialog(
                  Dialog(
                    backgroundColor: Colors.transparent,
                    insetPadding: EdgeInsets.all(10.w),
                    child: Stack(
                      alignment: Alignment.center,
                      children: <Widget>[
                        InteractiveViewer(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20.r),
                            child: Image.network(
                              attachments,
                              fit: BoxFit.contain,
                              errorBuilder: (c, e, st) => const Center(
                                child: Icon(
                                  Icons.broken_image,
                                  color: Colors.white,
                                  size: 50,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 0,
                          right: 0,
                          child: IconButton(
                            icon: const Icon(
                              Icons.cancel,
                              color: AppColors.error,
                              size: 30,
                            ),
                            onPressed: () => Get.back(),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.image_outlined, size: 16.sp),
                  SizedBox(width: 6.w),
                  Expanded(
                    child: Text(
                      attachments.split('/').last,
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            )
          : Row(
              children: [
                const Icon(Icons.insert_drive_file, color: AppColors.white),
                SizedBox(width: 8.w),
                Text(
                  attachments,
                  style: TextStyle(
                    letterSpacing: 0,
                    fontSize: 12.sp,
                    color: AppColors.white,
                  ),
                ),
              ],
            ),
    );
  }
}
