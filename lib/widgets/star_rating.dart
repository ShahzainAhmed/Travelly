import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:travel_bali/resources/app_colors.dart';
import 'package:travel_bali/resources/app_typography.dart';

class StarRating extends StatelessWidget {
  final Color? color;
  final String title;
  const StarRating({
    super.key,
    required this.title,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.5.h),
      decoration: BoxDecoration(
        border: Border.all(color: color ?? AppColors.kGreyColor),
        borderRadius: BorderRadius.circular(50.r),
      ),
      child: Row(
        children: [
          Icon(
            Iconsax.star,
            color: color ?? AppColors.kWhiteColor,
            size: 13.sp,
          ),
          SizedBox(width: 4.w),
          Text(
            title,
            style: AppTypography.interMedium(9)
                .copyWith(color: color ?? AppColors.kWhiteColor),
          ),
        ],
      ),
    );
  }
}
