// ignore_for_file: deprecated_member_use
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:travelly/models/card_model.dart';
import 'package:travelly/resources/app_colors.dart';
import 'package:travelly/resources/app_typography.dart';
import 'package:travelly/widgets/circle_icon.dart';

class UpcomingToursWidget extends StatelessWidget {
  final List<CardModel> upcomingCards;
  const UpcomingToursWidget({super.key, required this.upcomingCards});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 230.h,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        separatorBuilder: (context, index) => SizedBox(width: 14.w),
        scrollDirection: Axis.horizontal,
        itemCount: upcomingCards.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(bottom: 16.h),
            child: FadeInUp(
              duration: const Duration(milliseconds: 800), // longer
              child: Container(
                width: 240.w,
                decoration: BoxDecoration(
                  color: AppColors.kWhiteColor,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.kGreyColor.withOpacity(0.2),
                      blurRadius: 10.r,
                      offset: Offset(0, 5.h),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(18.r),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 140.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(18.r),
                          topRight: Radius.circular(18.r),
                        ),
                        image: DecorationImage(
                          image: AssetImage(upcomingCards[index].image),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          left: 20.w, right: 20.w, bottom: 14.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 4.h),
                              Text(
                                upcomingCards[index].title,
                                style: AppTypography.interBold(14),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                "from \$${upcomingCards[index].price} / person",
                                style: AppTypography.interMedium(10)
                                    .copyWith(color: AppColors.kGreyColor),
                              ),
                              SizedBox(height: 4.h),
                              Row(
                                children: [
                                  Icon(
                                    Iconsax.star,
                                    size: 12.sp,
                                    color: AppColors.kBlackColor,
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    upcomingCards[index].rating.toString(),
                                    style: AppTypography.interMedium(10),
                                  ),
                                  SizedBox(width: 10.w),
                                  Text(
                                    "${upcomingCards[index].reviews} Reviews",
                                    style: AppTypography.interBold(10)
                                        .copyWith(color: AppColors.kGreyColor),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              CircleIcon(
                                radius: 18.r,
                                icon: Icons.arrow_forward,
                                backgroundColor: AppColors.kBlackColor,
                                color: AppColors.kWhiteColor,
                              )
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
