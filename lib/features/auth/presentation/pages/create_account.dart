import 'package:flutter/material.dart';
import 'package:foodie_admin/core/constant/images/app_images.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_image.dart';
import 'package:foodie_admin/features/auth/presentation/controllers/create_account_controller.dart';
import 'package:get/get.dart';

class CreateAccountPage extends GetView<CreateAccountController> {
  const CreateAccountPage({super.key});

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
                () => AbsorbPointer(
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

// ─── Header ───────────────────────────────────────────────────────────────────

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
            decoration: const BoxDecoration(
              color: Color.fromARGB(121, 248, 248, 248),
              shape: BoxShape.circle,
            ),
            child: AppImage.asset(
              AppImages.logo,
              width: 28,
              height: 28,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Create Account',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Register your restaurant on Foodie',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.75),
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
  final CreateAccountController controller;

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
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _NameField(controller: controller),
              const SizedBox(height: 16),
              _EmailField(controller: controller),
              const SizedBox(height: 16),
              _PasswordField(controller: controller),
              const SizedBox(height: 16),
              _ConfirmPasswordField(controller: controller),
              const SizedBox(height: 24),
              _RegisterButton(controller: controller),
              const SizedBox(height: 20),
              _OrDivider(),
              const SizedBox(height: 16),
              _LoginButton(),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Name Field ───────────────────────────────────────────────────────────────

class _NameField extends StatelessWidget {
  const _NameField({required this.controller});
  final CreateAccountController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller.nameController,
      keyboardType: TextInputType.name,
      textInputAction: TextInputAction.next,
      textCapitalization: TextCapitalization.words,
      autofocus: true,
      decoration: const InputDecoration(
        labelText: 'Full name',
        prefixIcon: Icon(Icons.person_outline_rounded),
        border: OutlineInputBorder(),
      ),
      validator: (value) {
        final name = value?.trim() ?? '';
        if (name.isEmpty) return 'Name is required';
        if (name.length < 3) return 'Name must be at least 3 characters';
        return null;
      },
    );
  }
}

// ─── Email Field ──────────────────────────────────────────────────────────────

class _EmailField extends StatelessWidget {
  const _EmailField({required this.controller});
  final CreateAccountController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller.emailController,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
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
  final CreateAccountController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => TextFormField(
        controller: controller.passwordController,
        obscureText: !controller.isPasswordVisible.value,
        textInputAction: TextInputAction.next,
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
          if (value.length < 6) return 'Password must be at least 6 characters';
          return null;
        },
      ),
    );
  }
}

// ─── Confirm Password Field ───────────────────────────────────────────────────

class _ConfirmPasswordField extends StatelessWidget {
  const _ConfirmPasswordField({required this.controller});
  final CreateAccountController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => TextFormField(
        controller: controller.confirmPasswordController,
        obscureText: !controller.isConfirmPasswordVisible.value,
        textInputAction: TextInputAction.done,
        onFieldSubmitted: (_) => controller.register(),
        decoration: InputDecoration(
          labelText: 'Confirm password',
          prefixIcon: const Icon(Icons.lock_outline_rounded),
          border: const OutlineInputBorder(),
          suffixIcon: IconButton(
            onPressed: controller.toggleConfirmPasswordVisibility,
            icon: Icon(
              controller.isConfirmPasswordVisible.value
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
            ),
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) return 'Please confirm password';
          // Cross-field validation — password match check
          if (value != controller.passwordController.text) {
            return 'Passwords do not match';
          }
          return null;
        },
      ),
    );
  }
}

// ─── Register Button ──────────────────────────────────────────────────────────

class _RegisterButton extends StatelessWidget {
  const _RegisterButton({required this.controller});
  final CreateAccountController controller;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: controller.isLoading.value ? null : controller.register,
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
          : const Text('Create account', style: TextStyle(fontSize: 15)),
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
            style: TextStyle(fontSize: 12, color: context.colors.textSecondary),
          ),
        ),
        Expanded(child: Divider(color: context.colors.divider, thickness: 0.5)),
      ],
    );
  }
}

// ─── Login Button ─────────────────────────────────────────────────────────────

class _LoginButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () => Get.back(),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        side: BorderSide(color: context.colors.primary, width: 0.5),
      ),
      child: const Text('Already have an account? Sign in',
          style: TextStyle(fontSize: 15)),
    );
  }
}
