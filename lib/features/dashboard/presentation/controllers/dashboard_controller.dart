import 'package:flutter/material.dart';
import 'package:foodie_admin/features/auth/presentation/controllers/auth_controller.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  final currentIndex = 0.obs;
  final PageController pageController = PageController();
  final AuthController authController = Get.find<AuthController>(); 

  void changeTab(int index) {
    if (index < 0) return;
    currentIndex.value = index;
    if (pageController.hasClients) {
        pageController.jumpToPage(index);
    }
  }

  void logout() async{
    await authController.logout();
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
