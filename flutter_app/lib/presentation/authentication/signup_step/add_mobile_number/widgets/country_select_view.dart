import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../utils/constants/app_colors.dart';
import '../controller/add_mobile_number_controller.dart';

class CountrySelectView extends GetView<AddMobileNumberController> {
  const CountrySelectView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: controller.countryList.length,
      separatorBuilder: (_, _) => Divider(color: AppColors.disableColor),
      itemBuilder: (context, index) {
        final country = controller.countryList[index];
        final name = country.name;
        final code = country.dialCode;
        final flag = country.code;
        final isSelected = controller.selectedCountry.value == name;

        return ListTile(
          key: ValueKey(country.id),
          contentPadding: EdgeInsets.symmetric(horizontal: 0.w),
          leading: SizedBox(
            width: 40.w,
            height: 40.w,
            child: Center(
              child: CountryFlag.fromCountryCode(
                flag ?? '',
                theme: ImageTheme(
                  height: 30.sp,
                  width: 30.sp,
                  shape: const Circle(),
                ),
              ),
            ),
          ),

          title: Text(
            name ?? '',
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              fontSize: 15.sp,
              color: isSelected
                  ? AppColors.textPrimary
                  : AppColors.textSecondary,
            ),
          ),
          trailing: Container(
            height: 30,
            width: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected
                  ? AppColors.selected
                  : AppColors.textPrimary.withValues(alpha: 0.04),
            ),
            child: Icon(
              Icons.check,
              size: 18.sp,
              color: isSelected
                  ? AppColors.white
                  : AppColors.textfieldHintColor,
            ),
          ),
          onTap: () => controller.selectCountry(
            country: name ?? '',
            code: code ?? '',
            flag: flag ?? '',
          ),
        );
      },
    );
  }
}
