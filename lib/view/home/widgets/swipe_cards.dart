// ignore_for_file: deprecated_member_use

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:travel_bali/resources/app_colors.dart';
import 'package:travel_bali/resources/app_typography.dart';

class SwipeCards extends StatelessWidget {
  final VoidCallback onTap;
  final String image;
  final String price;

  const SwipeCards({
    super.key,
    required this.image,
    required this.onTap,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Align(
        alignment: Alignment.topCenter,
        child: Container(
          height: 320.h,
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
                    height: 120.h,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withOpacity(0.4),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),

                // Optional category tag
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
                                child: CircleAvatar(
                                  backgroundColor: AppColors.kWhiteColor,
                                  radius: 20.h,
                                  child: Icon(
                                    Icons.arrow_forward_ios,
                                    color: AppColors.kBlackColor,
                                    size: 14.sp,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                )
                // Positioned(
                //   bottom: 16.h,
                //   left: 16.w,
                //   child: Container(
                //     padding:
                //         EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                //     decoration: BoxDecoration(
                //       color: Colors.white.withOpacity(0.7),
                //       borderRadius: BorderRadius.circular(20),
                //     ),
                //     child: Text(
                //       "From AED $price",
                //       style: TextStyle(
                //         fontSize: 14.sp,
                //         fontWeight: FontWeight.w500,
                //         color: Colors.black,
                //       ),
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
