import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SwipeDeleteBg extends StatelessWidget {
  final bool alignLeft;

  const SwipeDeleteBg({super.key, required this.alignLeft});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment:
          alignLeft ? Alignment.centerLeft : Alignment.centerRight,
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEEEE),
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: const Icon(
        Icons.delete,
        color: Colors.red,
      ),
    );
  }
}
