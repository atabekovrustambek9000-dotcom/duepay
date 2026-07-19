import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:intl/intl.dart';
import 'package:xanzu/common/widgets/common_page/common_page.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/common/widgets/extension/string_extension.dart';

import '../../../common/widgets/common_header/common_header.dart';
import '../../../common/widgets/empty_screen/empty_screen.dart';
import '../../../common/widgets/info_tile/info_tile.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import '../../../utils/helper/is_image.dart';
import '../model/kyc_history_response_model.dart';

class KycDetailsScreen extends StatelessWidget {
  final KycItem item;
  final String status;

  const KycDetailsScreen({super.key, required this.item, required this.status});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> fields = item.data ?? {};

    return CommonPage(
      child: Column(
        children: [
          CommonHeader(title: item.type ?? 'kycVerification.kycDetails'.trns()),
          if (fields.isEmpty)
            Expanded(child: EmptyScreen.empty())
          else ...[
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 18.w,
                    vertical: 12.h,
                  ),
                  child: Column(
                    children: [
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        itemCount: fields.length,
                        itemBuilder: (_, index) {
                          final key = fields.keys.elementAt(index);
                          final value = fields[key];

                          /// IMAGE FIELD
                          if (isImage(value)) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 12.h),
                                Text(
                                  key.toReadableText(),
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary60,
                                  ),
                                ),
                                SizedBox(height: 8.h),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12.r),
                                  child: Image.network(
                                    value.toString(),
                                    width: double.infinity,

                                    fit: BoxFit.cover,
                                    loadingBuilder:
                                        (context, child, loadingProgress) {
                                          if (loadingProgress == null) {
                                            return child;
                                          }
                                          return SizedBox(
                                            height: 200.h,
                                            child: Image.asset(
                                              AppImages.nidFront,
                                              fit: BoxFit.cover,
                                            ),
                                          );
                                        },
                                    errorBuilder: (_, _, _) =>
                                        const Icon(Icons.broken_image),
                                  ),
                                ),
                              ],
                            );
                          }
                          return InfoTile(
                            label: key.toReadableText(),
                            value: value?.toString() ?? '',
                          );
                        },
                      ),
                      SizedBox(height: 24.h),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 8.h,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.r),
                          border: Border.all(
                            color: AppColors.borderColor,
                            width: 2,
                          ),
                        ),
                        child: Column(
                          children: [
                            InfoTile(
                              label: 'order_details.summaryStatus'.trns(),
                              value: item.status?.capitalizeFirst ?? '',
                              valueColor: AppColors.white,
                              statusBg: status == 'approved'
                                  ? AppColors.success
                                  : status == 'rejected'
                                  ? AppColors.error
                                  : AppColors.pending,
                              isStatus: true,
                            ),
                            InfoTile(
                              label: 'kycVerification.submittedOn'.trns(),
                              value: DateFormat.yMMMd().format(
                                DateTime.parse(item.createdAt ?? ''),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 24.h),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
