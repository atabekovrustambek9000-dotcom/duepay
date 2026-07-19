// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:xanzu/common/widgets/common_button/app_button.dart';
// import 'package:xanzu/utils/constants/app_colors.dart';

// import '../../../common/widgets/auth_text_field/auth_text_field.dart';
// import '../controller/my_order_controller.dart';
// import 'animated_star_rating.dart';

// class AddOrderReviewSection extends GetView<MyOrderController> {
//   const AddOrderReviewSection({super.key, required this.index});

//   final int index;

//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       final expanded = controller.expandedReviewIndex.value == index;
//       final rating = controller.ratingFor(index);

//       return Column(
//         children: [
//           GestureDetector(
//             onTap: () => controller.toggleReview(index),
//             child: Container(
//               padding: EdgeInsets.all(12.w),
//               decoration: BoxDecoration(
//                 color: AppColors.background,
//                 borderRadius: BorderRadius.circular(12.r),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     'Rate & Review',
//                     style: TextStyle(
//                       fontWeight: FontWeight.w500,
//                       fontSize: 13.sp,
//                     ),
//                   ),
//                   SizedBox(width: 12.w),
//                   AnimatedStarRating(rating: rating),
//                   Icon(
//                     expanded
//                         ? Icons.keyboard_arrow_up
//                         : Icons.keyboard_arrow_down,
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           if (expanded) ...[
//             SizedBox(height: 12.h),

//             AuthTextField(
//               showLevel: false,
//               controller: controller.reviewController,
//               maxLines: 3,
//               hintText: 'Add your review here...',
//             ),

//             SizedBox(height: 12.h),

//             AppButton(text: "Submit Review", onPressed: () {}, height: 36.h),
//           ],
//         ],
//       );
//     });
//   }
// }
