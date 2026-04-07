import 'package:foodie_admin/features/views/auth/login_screen.dart';

import 'package:foodie_admin/features/views/main/main_screen.dart';
import 'package:get/get.dart';
import 'package:foodie_admin/core/routes/app_routes.dart';
import 'package:foodie_admin/features/views/splash/splash_screen.dart';

class AppRoute {
  static final routes = [
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
    GetPage(name: AppRoutes.home, page: () => const MainScreen()),
  ];
}
