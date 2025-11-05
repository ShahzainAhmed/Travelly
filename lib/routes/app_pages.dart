import 'package:get/get.dart';
import 'package:travelly/routes/app_routes.dart';
import 'package:travelly/view/detail/detail_screen.dart';
import 'package:travelly/view/home/home_screen.dart';
import 'package:travelly/view/splash/splash_screen.dart';
import 'package:travelly/widgets/bottom_bar_widget.dart';

class AppPages {
  AppPages._(); // private
  static var getPages = [
    GetPage(name: AppRoutes.splashScreen, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.bottomNavigationBar, page: () => const BottomBar()),
    GetPage(name: AppRoutes.homeScreen, page: () => const HomeScreen()),
    GetPage(name: AppRoutes.detailScreen, page: () => const DetailScreen()),
  ];
}
