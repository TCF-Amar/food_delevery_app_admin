import 'package:flutter/material.dart';
import 'package:foodie_admin/core/routes/app_routes.dart';
import 'package:get/get.dart';

class CreateAccountController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isLoading = false.obs;
  final isPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;

  void togglePasswordVisibility() =>
      isPasswordVisible.value = !isPasswordVisible.value;

  void toggleConfirmPasswordVisibility() =>
      isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;

  Future<void> register() async {
    if (!formKey.currentState!.validate()) return;
    isLoading.value = true;

    try {
      // TODO: call your auth repository
      // await authRepository.register(...)

      // Registration ke baad restaurant detail page pe bhejo
      Get.offAllNamed(AppRoutes.restaurantDetail);
    } catch (e) {
      Get.snackbar(
        'Registration Failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
