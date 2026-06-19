import 'package:foodie_admin/features/auth/presentation/pages/create_account.dart';
import 'package:foodie_admin/features/auth/presentation/pages/login_page.dart';
import 'package:foodie_admin/features/auth/presentation/pages/restaurant_detail_page.dart';
import 'package:foodie_admin/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:foodie_admin/features/splash/presentation/pages/splash_page.dart';
import 'package:get/get.dart';
import 'package:foodie_admin/core/routes/app_routes.dart';

class AppRoute {
  static final routes = [
    GetPage(name: AppRoutes.splash, page: () => const SplashPage()),
    GetPage(name: AppRoutes.login, page: () => const LoginPage()),
    GetPage(name: AppRoutes.createAccount, page: () => const CreateAccountPage()),
    GetPage(name: AppRoutes.home, page: () => const DashboardPage()),
    GetPage(name: AppRoutes.restaurantDetail, page: () => const RestaurantDetailPage()),
  ];
}
