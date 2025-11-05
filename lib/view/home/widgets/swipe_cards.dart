// ignore_for_file: deprecated_member_use

import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:like_button/like_button.dart';
import 'package:travel_bali/resources/app_colors.dart';
import 'package:travel_bali/resources/app_typography.dart';
import 'package:travel_bali/widgets/circle_icon.dart';
import 'package:travel_bali/widgets/star_rating.dart';

class SwipeCards extends StatefulWidget {
  final VoidCallback onTap;
  final String image;
  final String country;
  final String price;
  final String title;
  final double rating;
  final String reviews;
  final bool isLiked;
  final Function(bool) onLikeToggle;

  const SwipeCards({
    super.key,
    required this.image,
    required this.onTap,
    required this.price,
    required this.title,
    required this.rating,
    required this.country,
    required this.reviews,
    required this.isLiked,
    required this.onLikeToggle,
  });

  @override
  State<SwipeCards> createState() => _SwipeCardsState();
}

class _SwipeCardsState extends State<SwipeCards> {
  double dragPosition = 0;
  bool unlocked = false;

  @override
  Widget build(BuildContext context) {
    return Align(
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
              Image.asset(widget.image, fit: BoxFit.cover),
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
                padding: EdgeInsets.only(
                    left: 20.w, bottom: 60.h, right: 10.w, top: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: Container(
                        height: 40.h,
                        width: 40.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.kWhiteColor.withOpacity(0.5),
                          ),
                        ),
                        child: LikeButton(
                          isLiked: widget.isLiked,
                          onTap: (bool isLiked) async {
                            widget.onLikeToggle(!isLiked);
                            return !isLiked;
                          },
                          padding: EdgeInsets.only(left: 3.w, top: 2.h),
                          size: 24,
                          circleColor: CircleColor(
                            start: AppColors.kWhiteColor.withOpacity(0.5),
                            end: AppColors.kWhiteColor,
                          ),
                          bubblesColor: BubblesColor(
                            dotPrimaryColor: AppColors.kWhiteColor,
                            dotSecondaryColor:
                                AppColors.kWhiteColor.withOpacity(0.5),
                          ),
                          likeBuilder: (bool isLiked) {
                            return Icon(
                              isLiked
                                  ? CupertinoIcons.heart_fill
                                  : CupertinoIcons.heart,
                              color: isLiked
                                  ? AppColors.kWhiteColor
                                  : AppColors.kWhiteColor.withOpacity(0.7),
                              size: 24,
                            );
                          },
                        ),
                      ),
                    ),
                    Spacer(),
                    Text(
                      widget.country,
                      style: AppTypography.interMedium(14)
                          .copyWith(color: AppColors.kWhiteColor),
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      widget.title,
                      style: AppTypography.interExtraBold(16)
                          .copyWith(color: AppColors.kWhiteColor),
                    ),
                    SizedBox(height: 6.h),
                    Row(
                      children: [
                        StarRating(title: widget.rating.toString()),
                        SizedBox(width: 10.w),
                        Text(
                          "${widget.reviews} Reviews",
                          style: AppTypography.interMedium(10)
                              .copyWith(color: AppColors.kWhiteColor),
                        ),
                      ],
                    ),
                    SizedBox(height: 6.h),
                  ],
                ),
              ),

              // Slide-to-Explore
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 12.h, horizontal: 20.w),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(50.r),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 2.0, sigmaY: 2.0),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        height: 43.h,
                        width: Get.width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50.r),
                          color: AppColors.kWhiteColor.withOpacity(0.15),
                        ),
                        child: Stack(
                          alignment: Alignment.centerLeft,
                          children: [
                            Center(
                              child: AnimatedOpacity(
                                opacity: dragPosition > 100 ? 0.0 : 1,
                                duration: const Duration(milliseconds: 200),
                                child: Text("   Slide to Explore",
                                    style: AppTypography.interBold(12).copyWith(
                                        color: AppColors.kWhiteColor)),
                              ),
                            ),
                            // Draggable circle icon
                            Positioned(
                              left: dragPosition,
                              child: GestureDetector(
                                onHorizontalDragUpdate: (details) {
                                  setState(() {
                                    dragPosition += details.delta.dx;
                                    dragPosition = dragPosition.clamp(
                                        0.0, Get.width * 0.75 - 40.w);
                                  });
                                },
                                onHorizontalDragEnd: (details) {
                                  if (dragPosition > Get.width * 0.5 - 60.w) {
                                    // If dragged enough, trigger action
                                    setState(() {
                                      unlocked = true;
                                    });
                                    widget.onTap();
                                  }
                                  // Reset position
                                  Future.delayed(
                                    const Duration(milliseconds: 300),
                                    () {
                                      if (mounted) {
                                        setState(() {
                                          dragPosition = 0;
                                          unlocked = false;
                                        });
                                      }
                                    },
                                  );
                                },
                                child: CircleIcon(
                                  icon: Icons.arrow_forward_ios,
                                  radius: 18.h,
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
            ],
          ),
        ),
      ),
    );
  }
}
