import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  final currentIndex = 0.obs;
  final PageController pageController = PageController();

  void changeTab(int index) {
    if (index < 0) return;
    currentIndex.value = index;
    if (pageController.hasClients) {
        pageController.jumpToPage(index);
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
