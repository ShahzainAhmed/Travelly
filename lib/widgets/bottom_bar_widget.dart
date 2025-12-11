// ignore_for_file: deprecated_member_use

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:travelly/resources/app_colors.dart';
import 'package:travelly/view/home/home_screen.dart';

class BottomBar extends StatelessWidget {
  const BottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    return Scaffold(
      extendBody: true,
      body: Obx(() => controller.screens[controller.selectedIndex.value]),
      bottomNavigationBar: Obx(
        () => FadeInUp(
          animate: true,
          delay: const Duration(milliseconds: 200),
          duration: const Duration(milliseconds: 700),
          child: Container(
            margin: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 25.h),
            padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: AppColors.kBlackColor,
              borderRadius: BorderRadius.circular(40.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                  icon: Iconsax.home,
                  selectedIcon: Iconsax.home_15,
                  index: 0,
                  controller: controller,
                ),
                _buildNavItem(
                  icon: Iconsax.location,
                  selectedIcon: Iconsax.location,
                  index: 1,
                  controller: controller,
                ),
                _buildNavItem(
                  icon: Iconsax.heart,
                  selectedIcon: Iconsax.heart,
                  index: 2,
                  controller: controller,
                ),
                _buildNavItem(
                  icon: Iconsax.user,
                  selectedIcon: Iconsax.user,
                  index: 3,
                  controller: controller,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required IconData selectedIcon,
    required int index,
    required NavigationController controller,
  }) {
    final isSelected = controller.selectedIndex.value == index;
    return GestureDetector(
      onTap: () => controller.selectedIndex.value = index,
      child: Container(
        padding: EdgeInsets.all(isSelected ? 8.w : 6.w),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.kWhiteColor : Colors.transparent,
          borderRadius: BorderRadius.circular(50.r),
        ),
        child: Icon(
          isSelected ? selectedIcon : icon,
          color: isSelected ? AppColors.kBlackColor : AppColors.kWhiteColor,
          size: 24.sp,
        ),
      ),
    );
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;

  final screens = [
    HomeScreen(),
    HomeScreen(),
    HomeScreen(),
    HomeScreen(),
  ];
}
