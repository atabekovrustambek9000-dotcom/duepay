import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/image_string.dart';
import '../auth_text_field/auth_text_field.dart';
import '../extension/translation_extension.dart';

class CountryPickerField extends StatefulWidget {
  final String hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool isRequired;
  final List<String> countries;
  final ValueChanged<String>? onChanged;
  final bool isLoading;

  const CountryPickerField({
    super.key,
    required this.hintText,
    required this.controller,
    this.validator,
    this.isRequired = true,
    required this.countries,
    this.onChanged,
    this.isLoading = false,
  });

  @override
  State<CountryPickerField> createState() => _CountryPickerFieldState();
}

class _CountryPickerFieldState extends State<CountryPickerField> {
  final TextEditingController _searchController = TextEditingController();
  List<String> _filteredCountries = [];

  @override
  void initState() {
    super.initState();
    _filteredCountries = widget.countries;
    _searchController.addListener(() {
      _filterCountries();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterCountries() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredCountries = widget.countries
          .where((country) => country.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        TextFormField(
          controller: widget.controller,
          readOnly: true,
          onTap: () {
            _searchController.clear();
            _filteredCountries = widget.countries;
            _showCountryPicker(context);
          },
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 15.sp,
            letterSpacing: 0,
            fontWeight: FontWeight.w600,
          ),
          validator: widget.validator,
          decoration: InputDecoration(
            hintText: widget.hintText,

            hintStyle: TextStyle(
              fontSize: 15.sp,
              letterSpacing: 0,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary60,
            ),
            filled: true,
            fillColor: AppColors.white,
            suffixIcon: Padding(
              padding: const EdgeInsets.only(right: 6.0).r,
              child: Icon(
                Icons.keyboard_arrow_down_outlined,
                color: AppColors.textPrimary,
              ),
            ),
            prefixIcon: Padding(
              padding: EdgeInsets.only(left: 12.w, right: 8.w),
              child: SvgPicture.asset(
                AppImages.countryIcon,
                width: 17.w,
                height: 17.h,
                fit: BoxFit.contain,
                colorFilter: const ColorFilter.mode(
                  AppColors.textPrimary,
                  BlendMode.srcIn,
                ),
              ),
            ),

            prefixIconConstraints: const BoxConstraints(
              minWidth: 0,
              minHeight: 0,
            ),
            contentPadding: .symmetric(vertical: 15.h),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5).w,
              borderSide: BorderSide(
                color: AppColors.textPrimary.withValues(alpha: 0.16),
              ),
            ),
            border: OutlineInputBorder(
              borderRadius: .circular(5).w,
              borderSide: .none,
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: .circular(5).w,
              borderSide: const BorderSide(color: AppColors.error),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: .circular(5).w,
              borderSide: BorderSide(color: AppColors.blue.withAlpha(200)),
            ),
          ),
        ),
      ],
    );
  }

  void _showCountryPicker(BuildContext context) {
    Get.bottomSheet(
      StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
          return Container(
            height: Get.height * 0.6,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.vertical(
                top: const Radius.circular(20).w,
              ),
            ),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Container(
                    width: 34.w,
                    height: 5.h,
                    margin: const EdgeInsets.all(10).w,
                    decoration: BoxDecoration(
                      color: AppColors.grey.withAlpha(100),
                      borderRadius: BorderRadius.circular(10).w,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0.w),
                  child: Text(
                    "signUp.selectCountryTitle".trns(),
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: Divider(
                    thickness: 0.h,
                    color: AppColors.textPrimary.withValues(alpha: 0.5),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: AuthTextField(
                    label: 'signUp.country'.trns(),
                    hintText: 'signUp.searchCountry'.trns(),
                    labelFontSize: 16.sp,
                    labelFontWeight: FontWeight.w700,
                    controller: _searchController,
                    onChanged: (value) {
                      setState(() {
                        _filteredCountries = widget.countries
                            .where(
                              (country) => country.toLowerCase().contains(
                                value.toLowerCase(),
                              ),
                            )
                            .toList();
                      });
                    },
                    icon: Icons.search,
                    isRequired: false,
                    validator: null,
                  ),
                ),
                Expanded(
                  child: widget.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: ListView.builder(
                            itemCount: _filteredCountries.length,
                            padding: const EdgeInsets.all(0).r,
                            itemBuilder: (context, index) {
                              final country = _filteredCountries[index];
                              final isSelected =
                                  widget.controller.text == country;
                              return Container(
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.primary.withValues(
                                          alpha: 0.07,
                                        )
                                      : null,
                                  borderRadius: BorderRadius.circular(10).r,
                                ),
                                child: ListTile(
                                  title: Text(
                                    country,
                                    style: TextStyle(
                                      letterSpacing: 0,
                                      fontSize: 15.sp,
                                      fontWeight: isSelected
                                          ? FontWeight.w700
                                          : FontWeight.w600,
                                      color: isSelected
                                          ? AppColors.textPrimary
                                          : AppColors.textPrimary60,
                                    ),
                                  ),
                                  trailing: isSelected
                                      ? Icon(
                                          Icons.check_circle,
                                          color: AppColors.primary,
                                          size: 20.sp,
                                        )
                                      : null,
                                  selected: isSelected,
                                  onTap: () {
                                    widget.controller.text = country;
                                    widget.onChanged?.call(country);
                                    Get.back();
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                ),
              ],
            ),
          );
        },
      ),
      isScrollControlled: true,
    );
  }
}
