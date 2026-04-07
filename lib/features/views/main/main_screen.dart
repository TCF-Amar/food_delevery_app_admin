import 'package:flutter/material.dart';
import 'package:foodie_admin/features/controllers/main/main_controller.dart';
import 'package:get/state_manager.dart';

class MainScreen extends GetView<MainController> {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: controller.pageController,
        onPageChanged: controller.changeTab,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          Center(child: Text("Home Screen")),
          Center(child: Text("Orders Screen")),
          Center(child: Text("Products Screen")),
          Center(child: Text("Settings Screen")),
        ],
      ),
    );
  }
}
