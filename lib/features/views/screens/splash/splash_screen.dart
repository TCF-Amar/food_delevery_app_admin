import 'package:flutter/material.dart';
import 'package:foodie_admin/features/views/widgets/app_text.dart';
import 'package:foodie_admin/features/controllers/auth/auth_controller.dart';
import 'package:get/get.dart';

class SplashScreen extends GetView<AuthController> {
  const SplashScreen({super.key});



  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: AppText("Wait a moment")));
  }
}
