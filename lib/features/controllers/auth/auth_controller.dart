import 'package:flutter/material.dart';
import 'package:foodie_admin/core/error/app_error_handler.dart';
import 'package:foodie_admin/core/routes/app_routes.dart';
import 'package:foodie_admin/core/services/auth/auth_service.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();
  final loginFormKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final isLoggedIn = false.obs;
  final isLoading = false.obs;
  final isPasswordVisible = false.obs;

  @override
  void onInit() {
    super.onInit();
    Future.delayed(const Duration(seconds: 2), checkLoginStatus);
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void checkLoginStatus() {
    isLoading.value = true;
    isLoggedIn.value = _authService.isLoggedIn;

    if (isLoggedIn.value) {
      Get.offAllNamed(AppRoutes.home);
    } else {
      Get.offAllNamed(AppRoutes.login);
    }

    isLoading.value = false;
  }

  void togglePasswordVisibility() {
    isPasswordVisible.toggle();
  }

  Future<void> login() async {
    final form = loginFormKey.currentState;
    if (form == null || !form.validate()) return;

    isLoading.value = true;
    try {
      await _authService.login(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      isLoggedIn.value = true;
      Get.offAllNamed(AppRoutes.home);
    } catch (e, stackTrace) {
      AppErrorHandler.showError(
        title: 'Login failed',
        error: e,
        stackTrace: stackTrace,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
