import 'package:get/get.dart';
import 'package:travel_bali/routes/app_routes.dart';
import 'package:travel_bali/view/detail/detail_screen.dart';
import 'package:travel_bali/view/home/home_screen.dart';
import 'package:travel_bali/view/splash/splash_screen.dart';
import 'package:travel_bali/widgets/bottom_bar_widget.dart';

class AppPages {
  AppPages._(); // private
  static var getPages = [
    GetPage(name: AppRoutes.splashScreen, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.bottomNavigationBar, page: () => const BottomBar()),
    GetPage(name: AppRoutes.homeScreen, page: () => const HomeScreen()),
    GetPage(name: AppRoutes.detailScreen, page: () => const DetailScreen()),
  ];
}
