// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_bali/resources/app_assets.dart';
import 'package:travel_bali/resources/app_colors.dart';
import 'package:travel_bali/resources/app_typography.dart';
import 'package:travel_bali/view/home/widgets/search_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: 60.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hello, Shahzain",
                        style: AppTypography.interExtraBold(18),
                      ),
                      Text(
                        "Welcome to Bali",
                        style: AppTypography.interMedium(15)
                            .copyWith(color: AppColors.kGreyColor),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 24.r,
                        backgroundImage: const AssetImage(AppAssets.profilePic),
                      ),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(height: 20.h),
            SearchbarWidget(),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text("Explore new horizons!",
                  style: AppTypography.interBold(18)),
            ),
            SizedBox(height: 10.h),
            SizedBox(
              height: 28.h,
              child: ListView.separated(
                separatorBuilder: (context, index) => SizedBox(width: 10.w),
                scrollDirection: Axis.horizontal,
                physics: BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                itemCount: 6,
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    decoration: BoxDecoration(
                      color: AppColors.kBlackColor,
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                    child: Center(
                      child: Text(
                        "Asia",
                        style: AppTypography.interMedium(12)
                            .copyWith(color: AppColors.kWhiteColor),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20.h),
            Center(
              child: Container(
                width: 270.w,
                height: 300.h,
                decoration: BoxDecoration(
                  color: AppColors.kCategory3,
                  borderRadius: BorderRadius.circular(26.r),
                ),
                child: Center(
                    // child: Image.asset(
                    //   AppAssets.profilePic,
                    //   fit: BoxFit.cover,
                    // ),
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
