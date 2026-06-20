import 'package:flutter/material.dart';
import 'package:foodie_admin/core/error/app_error_handler.dart';
import 'package:foodie_admin/core/routes/app_routes.dart';
import 'package:foodie_admin/core/usecases/usecase.dart';
import 'package:foodie_admin/core/utils/permission_handler.dart';
import 'package:foodie_admin/features/auth/domain/usecases/check_login_status_usecase.dart';
import 'package:foodie_admin/features/auth/domain/usecases/check_profile_completion_usecase.dart';
import 'package:foodie_admin/features/auth/domain/usecases/login_usecase.dart';
import 'package:foodie_admin/features/auth/domain/usecases/logout_usecase.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final LoginUseCase _loginUseCase;
  final CheckLoginStatusUseCase _checkLoginStatusUseCase;
  final LogoutUseCase _logoutUseCase;
  final CheckProfileCompletionUseCase _checkProfileCompletionUseCase;

  AuthController({
    required LoginUseCase loginUseCase,
    required CheckLoginStatusUseCase checkLoginStatusUseCase,
    required LogoutUseCase logoutUseCase,
    required CheckProfileCompletionUseCase checkProfileCompletionUseCase,
  })  : _loginUseCase = loginUseCase,
        _checkLoginStatusUseCase = checkLoginStatusUseCase,
        _logoutUseCase = logoutUseCase,
        _checkProfileCompletionUseCase = checkProfileCompletionUseCase;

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

  Future<void> handlePostLoginNavigation() async {
    // Request location permission first after login/app start

    final result = await _checkProfileCompletionUseCase(NoParams());
    result.fold(
      (failure) {
        AppErrorHandler.showError(
          title: 'Profile Check Failed',
          error: failure.message,
        );
        Get.offAllNamed(AppRoutes.home); // Fallback to home if check fails
      },
      (isComplete) {
        if (isComplete) {
          Get.offAllNamed(AppRoutes.home);
        } else {
          Get.offAllNamed(AppRoutes.restaurantDetail);
        }
      },
    );
    await AppPermissionHandler.requestLocation();
  }

  Future<void> checkLoginStatus() async {
    isLoading.value = true;
    final result = await _checkLoginStatusUseCase(NoParams());

    result.fold(
      (failure) {
        isLoggedIn.value = false;
        Get.offAllNamed(AppRoutes.login);
      },
      (status) {
        isLoggedIn.value = status;
        if (isLoggedIn.value) {
          handlePostLoginNavigation();
        } else {
          Get.offAllNamed(AppRoutes.login);
        }
      },
    );

    isLoading.value = false;
    // await AppPermissionHandler.requestLocation();
  }

  void togglePasswordVisibility() {
    isPasswordVisible.toggle();
  }

  Future<void> login() async {
    final form = loginFormKey.currentState;
    if (form == null || !form.validate()) return;

    isLoading.value = true;
    final result = await _loginUseCase(
      LoginParams(
        email: emailController.text.trim(),
        password: passwordController.text,
      ),
    );

    result.fold(
      (failure) {
        AppErrorHandler.showError(
          title: 'Login failed',
          error: failure.message,
        );
      },
      (user) {
        isLoggedIn.value = true;
        handlePostLoginNavigation();
      },
    );

    isLoading.value = false;
  }

  Future<void> logout() async {
    isLoading.value = true;
    final result = await _logoutUseCase(NoParams());

    result.fold(
      (failure) {
        AppErrorHandler.showError(
          title: 'Logout failed',
          error: failure.message,
        );
      },
      (_) {
        isLoggedIn.value = false;
        Get.offAllNamed(AppRoutes.login);
      },
    );

    isLoading.value = false;
  }
}
