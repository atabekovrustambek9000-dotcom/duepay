import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:country_flags/country_flags.dart';
import 'package:xanzu/common/widgets/empty_screen/empty_screen.dart';

import '../../../../../common/widgets/auth_text_field/auth_text_field.dart';
import '../../../../../common/widgets/extension/translation_extension.dart';
import '../controller/add_mobile_number_controller.dart';
import '../../../../../utils/constants/app_colors.dart';

class CountryPickerBottomSheet extends GetView<AddMobileNumberController> {
  const CountryPickerBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.6,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
          ),
          child: Column(
            children: [
              SizedBox(height: 12.h),

              /// Drag Handle
              Container(
                height: 5.h,
                width: 50.w,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),

              SizedBox(height: 18.h),

              Text(
                "signUp.selectCountryTitle".trns(),
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 16.h),

              /// Search
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: AuthTextField(
                  showLevel: false,
                  onChanged: controller.searchCountry,
                  controller: controller.searchController,
                  hintText: "signUp.searchCountry".trns(),
                ),
              ),

              SizedBox(height: 16.h),

              /// Country List
              Expanded(
                child: Obx(() {
                  if (controller.filteredCountries.isEmpty) {
                    return EmptyScreen.empty(
                      size: 80,
                      title: "signUp.noCountryFound".trns(),
                    );
                  }

                  return ListView.separated(
                    controller: scrollController,
                    padding: EdgeInsets.all(20.r),
                    itemCount: controller.filteredCountries.length,
                    separatorBuilder: (_, _) =>
                        Divider(color: AppColors.disableColor),
                    itemBuilder: (context, index) {
                      final country = controller.filteredCountries[index];
                      final isSelected =
                          controller.selectedCountry.value == country.name;

                      return ListTile(
                        key: ValueKey(country.id),
                        contentPadding: EdgeInsets.zero,
                        leading: SizedBox(
                          width: 30.w,
                          height: 30.w,
                          child: CountryFlag.fromCountryCode(
                            country.code ?? '',
                            theme: ImageTheme(
                              height: 30.sp,
                              width: 30.sp,
                              shape: const Circle(),
                            ),
                          ),
                        ),
                        title: Text(
                          country.name ?? '',
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: isSelected
                                ? AppColors.textPrimary
                                : AppColors.textSecondary,
                          ),
                        ),
                        trailing: Text(
                          country.dialCode ?? '',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: isSelected
                                ? FontWeight.w500
                                : FontWeight.w400,
                            color: isSelected
                                ? AppColors.textPrimary
                                : AppColors.textSecondary,
                          ),
                        ),
                        onTap: () {
                          controller.selectCountry(
                            country: country.name ?? '',
                            code: country.dialCode ?? '',
                            flag: country.code ?? '',
                          );
                          controller.resetCountrySearch();
                          Get.back();
                        },
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }
}
