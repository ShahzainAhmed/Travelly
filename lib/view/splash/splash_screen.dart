import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:travel_bali/resources/app_assets.dart';
import 'package:travel_bali/resources/app_colors.dart';
import 'package:travel_bali/resources/app_typography.dart';
import 'package:travel_bali/routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double planeLeft = -300; // start off-screen (left)
  double planeBottom = 180; // starting height

  @override
  void initState() {
    super.initState();

    // start the diagonal animation
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        planeLeft = Get.width + 200; // move off to right
        planeBottom = Get.height * 0.6; // also move upward
      });
    });

    // navigate after animation
    Future.delayed(const Duration(seconds: 3), () {
      Get.offNamed(AppRoutes.bottomNavigationBar);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      body: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: FadeInDown(
              duration: const Duration(milliseconds: 1000),
              child: ZoomIn(
                duration: const Duration(milliseconds: 1200),
                child: Transform.translate(
                  offset: Offset(-40.w, 0),
                  child: Image.asset(
                    AppAssets.appLogo,
                    height: 100.h,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: Get.height * 0.5,
            right: 85.w,
            bottom: 0,
            child: SlideInRight(
              duration: const Duration(milliseconds: 1000),
              child: Text(
                "ravelly",
                style: AppTypography.interBold(35),
              ),
            ),
          ),
          AnimatedPositioned(
            duration: const Duration(seconds: 3),
            curve: Curves.easeInOut,
            left: planeLeft,
            bottom: planeBottom,
            child: Transform.rotate(
              angle: -0.2, // gives a tilted flying effect
              child: Image.asset(
                AppAssets.appLogo2,
                height: 180.h,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
