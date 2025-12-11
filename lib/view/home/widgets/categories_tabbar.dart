import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travelly/resources/app_colors.dart';
import 'package:travelly/resources/app_typography.dart';

class CategoriesTabbar extends StatefulWidget {
  const CategoriesTabbar({super.key});

  @override
  State<CategoriesTabbar> createState() => _CategoriesTabbarState();
}

class _CategoriesTabbarState extends State<CategoriesTabbar> {
  int isSelectedIndex = 0;

  List<String> categoriesList = [
    "All",
    "Europe",
    "South America",
    "North America",
    "Africa",
    "Australia",
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40.h,
      child: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(width: 10.w),
        scrollDirection: Axis.horizontal,
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        itemCount: categoriesList.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              setState(() => isSelectedIndex = index);
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    boxShadow: [
                      if (isSelectedIndex != index)
                        BoxShadow(
                          color: AppColors.kBlackColor.withOpacity(0.1),
                          blurRadius: 3,
                          spreadRadius: 1,
                          offset: const Offset(0, 1),
                        )
                    ],
                    color: isSelectedIndex == index
                        ? AppColors.kBlackColor
                        : AppColors.kWhiteColor,
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                  child: Center(
                    child: Text(
                      categoriesList[index],
                      style: AppTypography.interMedium(12).copyWith(
                        color: isSelectedIndex == index
                            ? AppColors.kWhiteColor
                            : AppColors.kGreyColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
