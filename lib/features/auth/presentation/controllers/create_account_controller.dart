import 'package:flutter/material.dart';
import 'package:foodie_admin/core/error/app_error_handler.dart';
import 'package:foodie_admin/core/utils/app_snackbar.dart';
import 'package:foodie_admin/features/auth/domain/usecases/register_usecase.dart';
import 'package:foodie_admin/features/auth/presentation/controllers/auth_controller.dart';
import 'package:get/get.dart';

class CreateAccountController extends GetxController {
  final RegisterUseCase _registerUseCase;

  CreateAccountController({
    required RegisterUseCase registerUseCase,
  }) : _registerUseCase = registerUseCase;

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
      final result = await _registerUseCase(
        RegisterParams(
          email: emailController.text.trim(),
          password: passwordController.text,
          name: nameController.text.trim(),
        ),
      );

      result.fold(
        (failure) {
          AppErrorHandler.showFailure(
            failure: failure,
            title: 'Registration Failed',
          );
        },
        (user) {
          // Update login status
          final authController = Get.find<AuthController>();
          authController.isLoggedIn.value = true;

          // Use the centralized navigation logic to check for profile completion
          authController.handlePostLoginNavigation();
        },
      );
    } catch (e) {
      AppSnackBar.error(
        e.toString(),
        title: 'Registration Failed',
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
