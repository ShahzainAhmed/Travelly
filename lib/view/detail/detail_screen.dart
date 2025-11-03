import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:travel_bali/resources/app_assets.dart';
import 'package:travel_bali/resources/app_colors.dart';
import 'package:travel_bali/resources/app_typography.dart';
import 'package:travel_bali/widgets/circle_icon.dart';
import 'package:travel_bali/widgets/star_rating.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircleIcon(
              icon: Icons.arrow_back_ios_new,
              onTap: () => Get.back(),
            ),
            CircleIcon(icon: CupertinoIcons.heart, iconSize: 24)
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            height: 250.h,
            decoration: (BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppAssets.pic2),
                fit: BoxFit.cover,
              ),
            )),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: EdgeInsets.only(left: 30.w, right: 30.w, top: 30.h),
              height: Get.height * 0.7,
              decoration: BoxDecoration(
                color: AppColors.kBackgroundColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(34.r),
                  topRight: Radius.circular(34.r),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Bali",
                          style: AppTypography.interBold(20),
                        ),
                        StarRating(title: "5.0", color: AppColors.kGreyColor),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      "Bali offers a perfect mix of culture, nature, and adventure. From serence beaches and ...",
                      style: AppTypography.interLight(12),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      "Read More",
                      style: AppTypography.interMedium(12).copyWith(
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Upcoming tours",
                          style: AppTypography.interBold(18),
                        ),
                        Text(
                          "See all",
                          style: AppTypography.interMedium(12).copyWith(
                            decoration: TextDecoration.underline,
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 15.h),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 6.w, vertical: 6.h),
                      height: 200.h,
                      width: 240.w,
                      decoration: BoxDecoration(
                        color: AppColors.kCategory4,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 120.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14.r),
                              image: DecorationImage(
                                image: AssetImage(AppAssets.pic2),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Text(
                            "Iconic Bali",
                            style: AppTypography.interBold(16),
                          ),
                          Text(
                            "7 Days - from \$659/person",
                            style: AppTypography.interMedium(10),
                          ),
                          Text(
                            "Star 5.0 213 Reviews",
                            style: AppTypography.interMedium(10),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
