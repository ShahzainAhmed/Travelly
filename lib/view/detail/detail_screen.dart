// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:travelly/models/card_model.dart';
import 'package:travelly/resources/app_colors.dart';
import 'package:travelly/resources/app_typography.dart';
import 'package:travelly/view/detail/widgets/upcoming_tours_widget.dart';
import 'package:travelly/widgets/circle_icon.dart';
import 'package:travelly/widgets/star_rating.dart';
import 'package:animate_do/animate_do.dart'; // import this for animations

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  Duration _staggeredDelay(int index, {int base = 200, int step = 150}) {
    return Duration(milliseconds: base + (index * step));
  }

  @override
  Widget build(BuildContext context) {
    final cardData = Get.arguments as CardModel;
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
            CircleIcon(
              icon: Iconsax.heart,
              showLikeButton: true,
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          FadeIn(
            delay: _staggeredDelay(0),
            duration: const Duration(milliseconds: 500),
            child: Container(
              height: 250.h,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(cardData.detailImage),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: EdgeInsets.only(top: 16.h),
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
                    Divider(
                      height: 0.1,
                      thickness: 2.h,
                      indent: 160.w,
                      endIndent: 160.w,
                      color: AppColors.kGreyColor.withOpacity(0.2),
                    ),
                    SizedBox(height: 24.h),

                    FadeInUp(
                      delay: _staggeredDelay(0),
                      duration: const Duration(milliseconds: 700),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 30.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              cardData.title,
                              style: AppTypography.interExtraBold(18),
                            ),
                            StarRating(
                              title: cardData.rating.toString(),
                              color: AppColors.kGreyColor,
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 10.h),

                    // Country & Reviews
                    FadeInUp(
                      delay: _staggeredDelay(1),
                      duration: const Duration(milliseconds: 700),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 30.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              cardData.country,
                              style: AppTypography.interBold(14),
                            ),
                            Text(
                              "${cardData.reviews} Reviews",
                              style: AppTypography.interBold(12),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 20.h),

                    // Description
                    FadeInUp(
                      delay: _staggeredDelay(2),
                      duration: const Duration(milliseconds: 700),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 30.w),
                        child: Text(
                          cardData.description,
                          style: AppTypography.interMedium(12),
                        ),
                      ),
                    ),

                    SizedBox(height: 40.h),

                    // Upcoming Tours header
                    FadeInUp(
                      delay: _staggeredDelay(3),
                      duration: const Duration(milliseconds: 700),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 30.w),
                        child: Row(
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
                      ),
                    ),

                    SizedBox(height: 20.h),

                    // Upcoming Tours list
                    FadeInUp(
                      delay: _staggeredDelay(4),
                      duration: const Duration(milliseconds: 700),
                      child: UpcomingToursWidget(
                        upcomingCards: cardList
                            .where((card) => card.title != cardData.title)
                            .toList(),
                      ),
                    ),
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
