import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainController extends GetxController {
  final currentIndex = 0.obs;
  void changeTab(int index) {
    currentIndex.value = index;
  }
  final PageController pageController = PageController();
  
    
}