import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../utils/constants/app_colors.dart';
import '../controller/my_ticket_controller.dart';

class PickedFilesPreview extends StatelessWidget {
  final MyTicketController controller;
  const PickedFilesPreview({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.pickedReplyFiles.isEmpty) {
        return const SizedBox.shrink();
      }
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: controller.pickedReplyFiles.entries.map((entry) {
            final file = entry.value;
            final fileName = file.path.split('/').last;

            return Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: AppColors.textPrimary30),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.image_outlined,
                    size: 16.r,
                    color: AppColors.textPrimary60,
                  ),
                  SizedBox(width: 6.w),
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 50.w),
                    child: Text(
                      fileName,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  SizedBox(width: 6.w),
                  GestureDetector(
                    onTap: () {
                      controller.pickedReplyFiles.remove(entry.key);
                    },
                    child: Icon(
                      Icons.close,
                      size: 16.r,
                      color: AppColors.error,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      );
    });
  }
}
