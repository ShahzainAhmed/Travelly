import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_bali/resources/app_assets.dart';
import 'package:travel_bali/resources/app_colors.dart';
import 'package:travel_bali/resources/app_typography.dart';

class SearchbarWidget extends StatelessWidget {
  const SearchbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100.r),
          color: AppColors.kWhiteColor,
          boxShadow: [
            BoxShadow(
              color: AppColors.kBlackColor.withOpacity(0.08),
              spreadRadius: 0,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: TextField(
          decoration: InputDecoration(
            prefixIcon: const Icon(CupertinoIcons.search),
            suffixIcon: Container(
              decoration: BoxDecoration(
                color: AppColors.kBlackColor,
                borderRadius: BorderRadius.circular(100.r),
              ),
              child: Icon(Icons.filter_list, color: AppColors.kWhiteColor),
            ),
            hintText: "Search",
            hintStyle: AppTypography.interMedium(12)
                .copyWith(color: AppColors.kGreyColor),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(100.r),
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: AppColors.kWhiteColor,
          ),
        ),
      ),
    );
  }
}
