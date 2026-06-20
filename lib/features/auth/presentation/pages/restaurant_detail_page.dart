import 'package:flutter/material.dart';
import 'package:foodie_admin/core/constant/images/app_images.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_image.dart';
import 'package:foodie_admin/core/widgets/index.dart';
import 'package:foodie_admin/features/auth/presentation/controllers/auth_controller.dart';
import 'package:foodie_admin/features/auth/presentation/controllers/restaurant_detail_controller.dart';
import 'package:foodie_admin/features/auth/presentation/widgets/restaurant_section_card.dart';
import 'package:foodie_admin/features/auth/presentation/widgets/restaurant_section_header.dart';
import 'package:foodie_admin/features/auth/presentation/widgets/restaurant_text_field.dart';
import 'package:get/get.dart';

class RestaurantDetailPage extends StatelessWidget {
  const RestaurantDetailPage({super.key});

  Future<void> _selectTime(
      BuildContext context, TextEditingController textController) async {
    TimeOfDay initialTime = TimeOfDay.now();
    if (textController.text.isNotEmpty) {
      try {
        final parts = textController.text.split(':');
        if (parts.length == 2) {
          initialTime = TimeOfDay(
            hour: int.parse(parts[0]),
            minute: int.parse(parts[1]),
          );
        }
      } catch (_) {}
    }

    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.noScaling,
          ),
          child: Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.dark(
                primary: context.colors.primary,
                onPrimary: context.colors.textPrimary,
                surface: context.colors.surface,
                onSurface: context.colors.textPrimary,
              ),
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(
                  foregroundColor: context.colors.primary,
                ),
              ),
            ),
            child: child!,
          ),
        );
      },
    );

    if (picked != null) {
      final hour = picked.hour.toString().padLeft(2, '0');
      final minute = picked.minute.toString().padLeft(2, '0');
      textController.text = '$hour:$minute';
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<RestaurantDetailController>();

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: AppBar(
        backgroundColor: context.colors.transparent,
        surfaceTintColor: context.colors.transparent,
        shadowColor: context.colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: context.colors.textPrimary),
        title: AppText.large(
          'Complete Profile',
          color: context.colors.textPrimary,
        ),
        centerTitle: true,
        actions: [
          IconButton(
              onPressed: () {
                logoutConfirmDialog(context);
              },
              icon: Icon(Icons.logout, color: context.colors.primary))
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // --- Header Banner ---
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          vertical: 28, horizontal: 20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            context.colors.primary,
                            context.colors.primaryVariant,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color:
                                context.colors.primary.withValues(alpha: 0.2),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          )
                        ],
                      ),
                      child: Column(
                        children: [
                          Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: context.colors.secondary,
                                shape: BoxShape.circle,
                              ),
                              child: AppContainer(
                                  width: 64,
                                  height: 64,
                                  child: AppImage.asset(AppImages.logo))),
                          const SizedBox(height: 16),
                          AppText(
                            'Set Up Your Restaurant',
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: context.colors.onSurface,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 6),
                          AppText(
                            'Enter your operational details to start taking orders.',
                            fontSize: 13,
                            color: context.colors.onSurface,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // --- Card 1: General Info ---
                    RestaurantSectionCard(
                      header: const RestaurantSectionHeader(
                        title: 'Store Profile',
                        subtitle: 'Basic details about your business',
                        icon: Icons.business_rounded,
                      ),
                      children: [
                        RestaurantTextField(
                          controller: controller.restaurantNameController,
                          label: 'Restaurant Name',
                          prefixIcon: Icons.restaurant_rounded,
                          hintText: 'e.g. Pizza Palace',
                          validator: (value) => value == null || value.isEmpty
                              ? 'Please enter restaurant name'
                              : null,
                        ),
                        const SizedBox(height: 16),
                        RestaurantTextField(
                          controller: controller.emailController,
                          label: 'Contact Email',
                          prefixIcon: Icons.email_outlined,
                          hintText: 'e.g. hello@pizzapalace.com',
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter email';
                            }
                            if (!GetUtils.isEmail(value)) {
                              return 'Please enter a valid email';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        RestaurantTextField(
                          controller: controller.phoneController,
                          label: 'Phone Number',
                          prefixIcon: Icons.phone_outlined,
                          hintText: 'e.g. +1 123 456 7890',
                          keyboardType: TextInputType.phone,
                          validator: (value) => value == null || value.isEmpty
                              ? 'Please enter phone number'
                              : null,
                        ),
                      ],
                    ),

                    // --- Card 2: Location ---
                    RestaurantSectionCard(
                      header: const RestaurantSectionHeader(
                        title: 'Location Details',
                        subtitle: 'Where is your kitchen located?',
                        icon: Icons.location_on_rounded,
                      ),
                      children: [
                        RestaurantTextField(
                          controller: controller.addressController,
                          label: 'Complete Address',
                          prefixIcon: Icons.map_outlined,
                          hintText: 'Street address, City, ZIP',
                          validator: (value) => value == null || value.isEmpty
                              ? 'Please enter address'
                              : null,
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.my_location_rounded),
                            color: context.colors.primary,
                            tooltip: 'Get Current Location',
                            onPressed: () => controller.getCurrentLocation(),
                          ),
                        ),
                      ],
                    ),

                    // --- Card 3: Pricing & Financials ---
                    RestaurantSectionCard(
                      header: const RestaurantSectionHeader(
                        title: 'Pricing & Operations',
                        subtitle: 'Configure fees and tax rates',
                        icon: Icons.payments_rounded,
                      ),
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: RestaurantTextField(
                                controller: controller.deliveryFeeController,
                                label: 'Delivery Fee',
                                prefixIcon: Icons.local_shipping_outlined,
                                hintText: '0.00',
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                        decimal: true),
                                validator: (value) =>
                                    value == null || value.isEmpty
                                        ? 'Enter fee'
                                        : null,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: RestaurantTextField(
                                controller: controller.minOrderAmountController,
                                label: 'Min Order',
                                prefixIcon: Icons.shopping_bag_outlined,
                                hintText: '0.00',
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                        decimal: true),
                                validator: (value) =>
                                    value == null || value.isEmpty
                                        ? 'Enter amount'
                                        : null,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        RestaurantTextField(
                          controller: controller.gstPercentageController,
                          label: 'GST Percentage',
                          prefixIcon: Icons.percent_rounded,
                          hintText: '5.0',
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          validator: (value) => value == null || value.isEmpty
                              ? 'Please enter GST rate'
                              : null,
                        ),
                      ],
                    ),

                    // --- Card 4: Operating Hours ---
                    RestaurantSectionCard(
                      header: const RestaurantSectionHeader(
                        title: 'Operational Hours',
                        subtitle: 'When do you accept orders?',
                        icon: Icons.schedule_rounded,
                      ),
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: RestaurantTextField(
                                controller: controller.openingTimeController,
                                label: 'Opening Time',
                                prefixIcon: Icons.access_time_rounded,
                                hintText: '09:00',
                                readOnly: true,
                                onTap: () => _selectTime(
                                    context, controller.openingTimeController),
                                validator: (value) =>
                                    value == null || value.isEmpty
                                        ? 'Select time'
                                        : null,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: RestaurantTextField(
                                controller: controller.closingTimeController,
                                label: 'Closing Time',
                                prefixIcon: Icons.access_time_filled_rounded,
                                hintText: '22:00',
                                readOnly: true,
                                onTap: () => _selectTime(
                                    context, controller.closingTimeController),
                                validator: (value) =>
                                    value == null || value.isEmpty
                                        ? 'Select time'
                                        : null,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // --- Submit Button ---
                    Obx(() {
                      final isLoading = controller.isLoading.value;
                      return FilledButton(
                        onPressed: isLoading ? null : controller.updateDetails,
                        style: FilledButton.styleFrom(
                          backgroundColor: context.colors.primary,
                          foregroundColor: context.colors.onSurface,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: isLoading
                            ? SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: context.colors.onSurface,
                                ),
                              )
                            : AppText(
                                'Save & Continue',
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: context.colors.onSurface,
                              ),
                      );
                    }),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // log out confiramtion dialog
  void logoutConfirmDialog(
    BuildContext context,
  ) {
    final auth = Get.find<AuthController>();
    Get.dialog(
      AlertDialog(
        title: Text('Logout'),
        content: Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              auth.logout();
              Get.back();
            },
            child: Text('Logout'),
          ),
        ],
      ),
    );
  }
}
