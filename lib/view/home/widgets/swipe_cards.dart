// ignore_for_file: deprecated_member_use

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:travel_bali/resources/app_colors.dart';
import 'package:travel_bali/resources/app_typography.dart';
import 'package:travel_bali/widgets/circle_icon.dart';
import 'package:travel_bali/widgets/star_rating.dart';

class SwipeCards extends StatelessWidget {
  final VoidCallback onTap;
  final String image;
  final String price;
  final String title;
  final double rating;

  const SwipeCards({
    super.key,
    required this.image,
    required this.onTap,
    required this.price,
    required this.title,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Align(
        alignment: Alignment.topCenter,
        child: Container(
          height: 300.h,
          width: 260.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: AppColors.kBlackColor.withOpacity(0.4),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(25.r),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(image, fit: BoxFit.cover),
                // Subtle gradient overlay at the bottom
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: 200.h,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          AppColors.kBlackColor.withOpacity(0.8),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 20.w, bottom: 60.h),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Indonesia",
                        style: AppTypography.interMedium(14)
                            .copyWith(color: AppColors.kWhiteColor),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        title,
                        style: AppTypography.interExtraBold(16)
                            .copyWith(color: AppColors.kWhiteColor),
                      ),
                      SizedBox(height: 6.h),
                      Row(
                        children: [
                          StarRating(title: rating.toString()),
                          SizedBox(width: 10.w),
                          Text(
                            "217 Reviews",
                            style: AppTypography.interMedium(10)
                                .copyWith(color: AppColors.kWhiteColor),
                          ),
                        ],
                      ),
                      SizedBox(height: 6.h),
                    ],
                  ),
                ),

                // See More Container
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
                    child: ClipRRect(
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 3.0, sigmaY: 3.0),
                        child: Container(
                          width: Get.width,
                          height: 42.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50.r),
                            color: AppColors.kWhiteColor.withOpacity(0.3),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Center(
                                child: Text(
                                  "See More",
                                  style: AppTypography.interBold(12)
                                      .copyWith(color: AppColors.kWhiteColor),
                                ),
                              ),
                              Positioned(
                                right: 0.w,
                                child:
                                    CircleIcon(icon: Icons.arrow_forward_ios),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
