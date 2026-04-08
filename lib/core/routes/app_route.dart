import 'package:foodie_admin/features/views/screens/auth/login_screen.dart';

import 'package:foodie_admin/features/views/screens/main/main_screen.dart';
import 'package:get/get.dart';
import 'package:foodie_admin/core/routes/app_routes.dart';
import 'package:foodie_admin/features/views/screens/splash/splash_screen.dart';


class AppRoute {
  static final routes = [
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
    GetPage(name: AppRoutes.home, page: () => const MainScreen()),
  ];
}
