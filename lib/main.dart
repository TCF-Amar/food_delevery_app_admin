import 'package:flutter/material.dart';
import 'package:foodie_admin/core/dependency_injection/init_di.dart';
import 'package:foodie_admin/core/routes/app_route.dart';
import 'package:foodie_admin/core/routes/app_routes.dart';
import 'package:foodie_admin/core/theme/app_theme.dart';
import 'package:get/get.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await InitDi.init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Foodie Admin',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.splash,
      getPages: AppRoute.routes,
    );
  }
}
