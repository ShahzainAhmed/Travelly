// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_bali/resources/app_colors.dart';

class CircleIcon extends StatelessWidget {
  final VoidCallback? onTap;
  final Color? color;
  final double? iconSize;
  final IconData icon;
  final double? radius;
  final Color? backgroundColor;

  const CircleIcon({
    super.key,
    this.onTap,
    this.color,
    this.iconSize,
    required this.icon,
    this.radius,
    this.backgroundColor,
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
          child: Icon(
            icon,
            color: color ?? AppColors.kBlackColor,
            size: iconSize ?? 18.sp,
          ),
        ),
      ),
    );
  }
}
