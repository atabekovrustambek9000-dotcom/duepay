import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common/widgets/common_network_image/common_network_image.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/helper/spin_loader.dart';
import '../../add_money/model/add_money_method_response_model.dart';
import '../controller/payment_option_controller.dart';

class GatewaySelector extends GetView<PaymentOptionsController> {
  const GatewaySelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 2.h),
        child: Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(18.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: controller.toggleExpandGateway,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'paymentOptions.selectGateway'.trns(),
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Icon(
                      controller.isExpandedGateway.value
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16.h),
              if (controller.isLoadingGateways.value)
                SpinLoader.loader(size: 80)
              else if (controller.gatewayMethods.isEmpty)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: Text(
                    'empty.gatewayEmpty'.trns(),
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.profileTextColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                )
              else
                GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 12.h,
                    crossAxisSpacing: 12.w,
                    mainAxisExtent: 70.h,
                  ),
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.isExpandedGateway.value
                      ? controller.gatewayMethods.length
                      : _collapsedCount(controller.gatewayMethods.length),
                  itemBuilder: (context, index) {
                    final gateway = controller.gatewayMethods[index];
                    return _GatewayTile(gateway: gateway);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  int _collapsedCount(int total) {
    if (total < 4) return total;
    return 4;
  }
}

class _GatewayTile extends GetView<PaymentOptionsController> {
  final AddMoneyMethod gateway;

  const _GatewayTile({required this.gateway});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isSelected =
          controller.selectedGatewayMethod.value?.id == gateway.id;

      return GestureDetector(
        onTap: () => controller.selectGateway(gateway),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.borderColor,
                  width: isSelected ? 1.5.w : 1.w,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: gateway.gatewayLogo?.isNotEmpty == true
                        ? CommonNetworkImage(
                            imageUrl: gateway.gatewayLogo!,
                            fit: BoxFit.contain,
                            borderRadius: BorderRadius.circular(5.r),
                            errorBorderRadius: BorderRadius.circular(5.r),
                          )
                        : Icon(
                            Icons.account_balance_wallet_outlined,
                            size: 24.r,
                            color: AppColors.textPrimary,
                          ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    gateway.name ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Positioned(
                top: -8.h,
                right: -5.w,
                child: Container(
                  height: 16.h,
                  width: 16.w,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(
                      Icons.check,
                      color: AppColors.black,
                      size: 10.r,
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
    });
  }
}
