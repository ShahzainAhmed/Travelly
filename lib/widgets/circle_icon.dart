// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:like_button/like_button.dart';
import 'package:iconsax/iconsax.dart';
import 'package:travelly/resources/app_colors.dart';

class CircleIcon extends StatelessWidget {
  final VoidCallback? onTap;
  final Color? color;
  final double? iconSize;
  final IconData icon;
  final double? radius;
  final Color? backgroundColor;

  // Optional LikeButton fields
  final bool? isLiked;
  final bool showLikeButton; // toggle for using LikeButton

  const CircleIcon({
    super.key,
    this.onTap,
    this.color,
    this.iconSize,
    required this.icon,
    this.radius,
    this.backgroundColor,
    this.isLiked,
    this.showLikeButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: (radius ?? 20.h) * 2,
        height: (radius ?? 20.h) * 2,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: AppColors.kBlackColor.withOpacity(0.3),
              blurRadius: 4,
              offset: const Offset(0, 2),
            )
          ],
          color: backgroundColor ?? AppColors.kWhiteColor,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: showLikeButton
              ? LikeButton(
                  padding: EdgeInsets.only(left: 3.w),
                  isLiked: isLiked ?? false,
                  onTap: (bool liked) async {
                    return !liked;
                  },
                  likeBuilder: (bool liked) {
                    return Icon(
                      liked ? Iconsax.heart5 : Iconsax.heart,
                      color: liked
                          ? AppColors.kCategory3
                          : (color ?? AppColors.kBlackColor),
                      size: iconSize ?? 18.sp,
                    );
                  },
                  circleColor: CircleColor(
                    start: AppColors.kCategory3.withOpacity(0.5),
                    end: AppColors.kCategory3,
                  ),
                  bubblesColor: BubblesColor(
                    dotPrimaryColor: AppColors.kCategory3,
                    dotSecondaryColor: AppColors.kCategory3.withOpacity(0.5),
                  ),
                )
              : Icon(
                  icon,
                  color: color ?? AppColors.kBlackColor,
                  size: iconSize ?? 18.sp,
                ),
        ),
      ),
    );
  }
}
