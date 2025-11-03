import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_bali/resources/app_colors.dart';

class CircleIcon extends StatelessWidget {
  final VoidCallback? onTap;
  final Color? color;
  final double? iconSize;
  final IconData icon;
  final double? radius;

  const CircleIcon({
    super.key,
    this.onTap,
    this.color,
    this.iconSize,
    required this.icon,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        backgroundColor: AppColors.kWhiteColor,
        radius: radius ?? 20.h,
        child: Icon(
          icon,
          color: color ?? AppColors.kBlackColor,
          size: iconSize ?? 18.sp,
        ),
      ),
    );
  }
}
