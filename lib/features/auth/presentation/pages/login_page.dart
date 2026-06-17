import 'package:flutter/material.dart';
import 'package:foodie_admin/core/constant/images/app_images.dart';
import 'package:foodie_admin/core/routes/app_routes.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_image.dart';
import 'package:foodie_admin/core/widgets/app_text.dart';
import 'package:foodie_admin/features/auth/presentation/controllers/auth_controller.dart';
import 'package:get/get.dart';

class LoginPage extends GetView<AuthController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Obx(
                // Single Obx wrapping the entire form — avoids multiple listeners
                () => AbsorbPointer(
                  // Blocks all interaction during loading (prevents double submit)
                  absorbing: controller.isLoading.value,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _Header(),
                      const SizedBox(height: 24),
                      _FormCard(controller: controller),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Header Section ───────────────────────────────────────────────────────────

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.colors.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
      child: Column(
        children: [
          Container(
              width: 80,
              height: 80,
        padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color.fromARGB(121, 248, 248, 248).withValues(alpha: 0.7),

                shape: BoxShape.circle,
              ),
              child: AppImage.asset(
                AppImages.logo,
                width: 28,
                height: 28,
                
                
              )),
          const SizedBox(height: 12),
          const Text(
            'Foodie Admin',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Sign in to manage your food store',
            style: TextStyle(
              color: Colors.white.withOpacity(0.75),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Form Card ────────────────────────────────────────────────────────────────

class _FormCard extends StatelessWidget {
  const _FormCard({required this.controller});
  final AuthController controller;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: context.colors.divider, width: 0.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: controller.loginFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _EmailField(controller: controller),
              const SizedBox(height: 16),
              _PasswordField(controller: controller),
              const SizedBox(height: 12),
              _RememberForgotRow(controller: controller),
              const SizedBox(height: 20),
              _LoginButton(controller: controller),
              const SizedBox(height: 20),
              _OrDivider(),
              const SizedBox(height: 16),
              _RegisterButton(),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Email Field ──────────────────────────────────────────────────────────────

class _EmailField extends StatelessWidget {
  const _EmailField({required this.controller});
  final AuthController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller.emailController,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      autofocus: true, // UX: focus email immediately on page open
      decoration: const InputDecoration(
        labelText: 'Email address',
        prefixIcon: Icon(Icons.mail_outline_rounded),
        border: OutlineInputBorder(),
      ),
      validator: (value) {
        final email = value?.trim() ?? '';
        if (email.isEmpty) return 'Email is required';
        if (!GetUtils.isEmail(email)) return 'Enter a valid email';
        return null;
      },
    );
  }
}

// ─── Password Field ───────────────────────────────────────────────────────────

class _PasswordField extends StatelessWidget {
  const _PasswordField({required this.controller});
  final AuthController controller;

  @override
  Widget build(BuildContext context) {
    // No Obx needed here — parent Obx already covers isPasswordVisible
    return Obx(() => TextFormField(
          controller: controller.passwordController,
          obscureText: !controller.isPasswordVisible.value,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => controller.login(),
          decoration: InputDecoration(
            labelText: 'Password',
            prefixIcon: const Icon(Icons.lock_outline_rounded),
            border: const OutlineInputBorder(),
            suffixIcon: IconButton(
              onPressed: controller.togglePasswordVisibility,
              icon: Icon(
                controller.isPasswordVisible.value
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) return 'Password is required';
            if (value.length < 6)
              return 'Password must be at least 6 characters';
            return null;
          },
        ));
  }
}

// ─── Remember Me + Forgot Password ───────────────────────────────────────────

class _RememberForgotRow extends StatelessWidget {
  const _RememberForgotRow({required this.controller});
  final AuthController controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Spacer(),
        TextButton(
          onPressed: () {
            // TODO: navigate to forgot password
          },
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: const Size(0, 36),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: const Text('Forgot password?', style: TextStyle(fontSize: 13)),
        ),
      ],
    );
  }
}

// ─── Login Button ─────────────────────────────────────────────────────────────

class _LoginButton extends StatelessWidget {
  const _LoginButton({required this.controller});
  final AuthController controller;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: controller.isLoading.value ? null : controller.login,
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: controller.isLoading.value
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
          : const Text('Sign in', style: TextStyle(fontSize: 15)),
    );
  }
}

// ─── OR Divider ───────────────────────────────────────────────────────────────

class _OrDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(color: context.colors.divider, thickness: 0.5)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'or',
            style: TextStyle(
              fontSize: 12,
              color: context.colors.textSecondary,
            ),
          ),
        ),
        Expanded(child: Divider(color: context.colors.divider, thickness: 0.5)),
      ],
    );
  }
}

// ─── Register Button ──────────────────────────────────────────────────────────

class _RegisterButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () {
        Get.toNamed(AppRoutes.createAccount);
      },
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        side: BorderSide(color: context.colors.primary, width: 0.5),
      ),
      child: const Text('Create new account', style: TextStyle(fontSize: 15)),
    );
  }
}
