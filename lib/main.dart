import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:home_indicator/home_indicator.dart';
import 'package:travel_bali/resources/app_themes.dart';
import 'package:travel_bali/routes/app_pages.dart';
import 'package:travel_bali/routes/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HomeIndicator.hide();
  AppThemes.setSystemUIOverlayStyle();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Template',
          theme: AppThemes.defaultTheme,
          getPages: AppPages.getPages,
          initialRoute: AppRoutes.homeScreen,
        );
      },
    );
  }
}