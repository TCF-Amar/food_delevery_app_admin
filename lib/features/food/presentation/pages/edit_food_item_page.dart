import 'dart:io';
import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_image.dart';
import 'package:foodie_admin/core/widgets/app_text.dart';
import 'package:foodie_admin/features/auth/presentation/widgets/restaurant_section_card.dart';
import 'package:foodie_admin/features/auth/presentation/widgets/restaurant_section_header.dart';
import 'package:foodie_admin/features/auth/presentation/widgets/restaurant_text_field.dart';
import 'package:foodie_admin/features/food/presentation/controllers/edit_food_item_controller.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditFoodItemPage extends GetView<EditFoodItemController> {
  final Map<String, dynamic> item;

  const EditFoodItemPage({super.key, required this.item});

  void _showNewCategoryDialog(BuildContext context) {
    final textController = TextEditingController();
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const AppText.medium(
          'Add New Category',
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
        content: TextField(
          controller: textController,
          autofocus: true,
          decoration: InputDecoration(
            labelText: 'Category Name',
            hintText: 'e.g. Desserts',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              if (textController.text.trim().isNotEmpty) {
                controller.createCategory(textController.text.trim());
              }
              Get.back();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: context.colors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Create', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showImagePickerOptions(BuildContext context) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppText.medium('Select Image Source', fontWeight: FontWeight.bold),
              const SizedBox(height: 16),
              ListTile(
                leading: Icon(Icons.photo_library_outlined, color: context.colors.primary),
                title: const Text('Gallery'),
                onTap: () {
                  Get.back();
                  controller.pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: Icon(Icons.camera_alt_outlined, color: context.colors.primary),
                title: const Text('Camera'),
                onTap: () {
                  Get.back();
                  controller.pickImage(ImageSource.camera);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Initialize controller state with item values
    controller.initializeWithItem(item);

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: AppText.large(
          'Edit Menu Item',
          color: context.colors.textPrimary,
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_rounded, color: context.colors.textPrimary),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // --- Card 1: Food Photos Gallery Editor ---
                    RestaurantSectionCard(
                      header: const RestaurantSectionHeader(
                        title: 'Food Images',
                        subtitle: 'Manage images of your dish',
                        icon: Icons.image_rounded,
                      ),
                      children: [
                        Obx(() {
                          final originalCount = controller.originalImageUrls.length;
                          final newCount = controller.newImagePaths.length;
                          final totalCount = originalCount + newCount;

                          if (totalCount == 0) {
                            return GestureDetector(
                              onTap: () => _showImagePickerOptions(context),
                              child: Container(
                                height: 140,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: context.isDark
                                      ? Colors.black.withValues(alpha: 0.1)
                                      : Colors.black.withValues(alpha: 0.02),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: context.colors.border.withValues(alpha: 0.5),
                                    width: 1.5,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.add_a_photo_outlined,
                                      size: 32,
                                      color: context.colors.primary,
                                    ),
                                    const SizedBox(height: 8),
                                    AppText.small(
                                      'Tap to select food images',
                                      color: context.colors.textSecondary,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }

                          return SizedBox(
                            height: 110,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: totalCount + 1,
                              itemBuilder: (context, index) {
                                if (index == totalCount) {
                                  // "+" Add More Button
                                  return GestureDetector(
                                    onTap: () => _showImagePickerOptions(context),
                                    child: Container(
                                      width: 110,
                                      margin: const EdgeInsets.only(right: 8),
                                      decoration: BoxDecoration(
                                        color: context.isDark
                                            ? Colors.black.withValues(alpha: 0.1)
                                            : Colors.black.withValues(alpha: 0.02),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: context.colors.border.withValues(alpha: 0.5),
                                          width: 1.5,
                                        ),
                                      ),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.add_photo_alternate_outlined,
                                            color: context.colors.primary,
                                            size: 28,
                                          ),
                                          const SizedBox(height: 4),
                                          AppText.small(
                                            'Add More',
                                            fontSize: 10,
                                            color: context.colors.textSecondary,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }

                                if (index < originalCount) {
                                  // Remote Original Image
                                  final url = controller.originalImageUrls[index];
                                  return Container(
                                    width: 110,
                                    margin: const EdgeInsets.only(right: 8),
                                    child: Stack(
                                      children: [
                                        Positioned.fill(
                                          child: AppImage.network(
                                            url,
                                            borderRadius: BorderRadius.circular(12),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        Positioned(
                                          top: 4,
                                          right: 4,
                                          child: GestureDetector(
                                            onTap: () => controller.removeOriginalImage(index),
                                            child: Container(
                                              padding: const EdgeInsets.all(4),
                                              decoration: const BoxDecoration(
                                                color: Colors.black54,
                                                shape: BoxShape.circle,
                                              ),
                                              child: const Icon(
                                                Icons.close_rounded,
                                                color: Colors.white,
                                                size: 14,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                } else {
                                  // New Local Image
                                  final newIndex = index - originalCount;
                                  final path = controller.newImagePaths[newIndex];
                                  return Container(
                                    width: 110,
                                    margin: const EdgeInsets.only(right: 8),
                                    child: Stack(
                                      children: [
                                        Positioned.fill(
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(12),
                                            child: Image.file(
                                              File(path),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          top: 4,
                                          right: 4,
                                          child: GestureDetector(
                                            onTap: () => controller.removeNewImage(newIndex),
                                            child: Container(
                                              padding: const EdgeInsets.all(4),
                                              decoration: const BoxDecoration(
                                                color: Colors.black54,
                                                shape: BoxShape.circle,
                                              ),
                                              child: const Icon(
                                                Icons.close_rounded,
                                                color: Colors.white,
                                                size: 14,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }
                              },
                            ),
                          );
                        }),
                      ],
                    ),

                    // --- Card 2: General Details ---
                    RestaurantSectionCard(
                      header: const RestaurantSectionHeader(
                        title: 'Item Information',
                        subtitle: 'Name, Category and Details',
                        icon: Icons.fastfood_rounded,
                      ),
                      children: [
                        RestaurantTextField(
                          controller: controller.nameController,
                          label: 'Dish Name',
                          prefixIcon: Icons.restaurant_menu_rounded,
                          hintText: 'e.g. Classic Margherita Pizza',
                          validator: (value) => value == null || value.isEmpty
                              ? 'Please enter dish name'
                              : null,
                        ),
                        const SizedBox(height: 16),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Obx(() {
                                final selectedId = controller.selectedCategoryId.value;
                                return DropdownButtonFormField<String>(
                                  initialValue: selectedId,
                                  decoration: InputDecoration(
                                    labelText: 'Category',
                                    prefixIcon: Icon(
                                      Icons.category_outlined,
                                      color: context.colors.textSecondary.withValues(alpha: 0.7),
                                    ),
                                    filled: true,
                                    fillColor: context.isDark
                                        ? const Color.fromARGB(255, 0, 0, 0).withValues(alpha: 0.02)
                                        : Colors.black.withValues(alpha: 0.01),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(color: context.colors.border),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(color: context.colors.border),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(color: context.colors.primary),
                                    ),
                                  ),
                                  items: controller.categories.map((category) {
                                    return DropdownMenuItem<String>(
                                      value: category['id'] as String?,
                                      child: Text(
                                        category['name']?.toString() ?? '',
                                        style: TextStyle(color: context.colors.textPrimary),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (value) {
                                    controller.selectedCategoryId.value = value;
                                  },
                                );
                              }),
                            ),
                            const SizedBox(width: 8),
                            IconButton(
                              onPressed: () => _showNewCategoryDialog(context),
                              icon: const Icon(Icons.add_circle_outline_rounded),
                              color: context.colors.primary,
                              iconSize: 32,
                              tooltip: 'Add new category',
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        RestaurantTextField(
                          controller: controller.descriptionController,
                          label: 'Description',
                          prefixIcon: Icons.description_outlined,
                          hintText: 'Describe ingredients, size, toppings...',
                          keyboardType: TextInputType.multiline,
                        ),
                      ],
                    ),

                    // --- Card 3: Pricing & Timing ---
                    RestaurantSectionCard(
                      header: const RestaurantSectionHeader(
                        title: 'Pricing & Prep Time',
                        subtitle: 'Configure pricing and customer wait time',
                        icon: Icons.timer_outlined,
                      ),
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: RestaurantTextField(
                                controller: controller.priceController,
                                label: 'Price (₹)',
                                prefixIcon: Icons.payments_outlined,
                                hintText: '0',
                                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Enter price';
                                  }
                                  if (double.tryParse(value) == null) {
                                    return 'Invalid number';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: RestaurantTextField(
                                controller: controller.prepTimeController,
                                label: 'Prep Time (Mins)',
                                prefixIcon: Icons.schedule_rounded,
                                hintText: '15',
                                keyboardType: TextInputType.number,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Enter time';
                                  }
                                  if (int.tryParse(value) == null) {
                                    return 'Invalid integer';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    // --- Card 4: Status Toggles ---
                    RestaurantSectionCard(
                      header: const RestaurantSectionHeader(
                        title: 'Item Settings',
                        subtitle: 'Veg/Non-Veg & Store availability',
                        icon: Icons.tune_rounded,
                      ),
                      children: [
                        Obx(() {
                          final isVeg = controller.isVeg.value;
                          return SwitchListTile.adaptive(
                            title: const Text('Is Vegetarian'),
                            subtitle: Text(
                              isVeg ? 'Only vegetarian ingredients' : 'Contains meat/egg/seafood',
                            ),
                            secondary: Icon(
                              Icons.spa_outlined,
                              color: isVeg ? context.colors.success : context.colors.primary,
                            ),
                            value: isVeg,
                            activeThumbColor: context.colors.success,
                            onChanged: (value) => controller.isVeg.value = value,
                          );
                        }),
                        const Divider(height: 1),
                        Obx(() {
                          final isAvailable = controller.isAvailable.value;
                          return SwitchListTile.adaptive(
                            title: const Text('Is Available'),
                            subtitle: Text(
                              isAvailable ? 'Customers can order now' : 'Item out of stock',
                            ),
                            secondary: Icon(
                              Icons.check_circle_outline_rounded,
                              color: isAvailable ? context.colors.primary : context.colors.textSecondary,
                            ),
                            value: isAvailable,
                            activeThumbColor: context.colors.primary,
                            onChanged: (value) => controller.isAvailable.value = value,
                          );
                        }),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // --- Save Button ---
                    Obx(() {
                      final loading = controller.isLoading.value;
                      return FilledButton(
                        onPressed: loading ? null : controller.updateDetails,
                        style: FilledButton.styleFrom(
                          backgroundColor: context.colors.primary,
                          foregroundColor: context.colors.onSurface,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: loading
                            ? SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: context.colors.onSurface,
                                ),
                              )
                            : AppText(
                                'Update Food Item',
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
}
