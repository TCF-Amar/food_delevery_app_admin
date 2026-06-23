import 'dart:io';
import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_text.dart';
import 'package:foodie_admin/features/food/presentation/controllers/add_food_item_controller.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AddFoodImageGallery extends StatelessWidget {
  const AddFoodImageGallery({super.key});

  void _showImagePickerOptions(
      BuildContext context, AddFoodItemController controller) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: context.colors.background,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppText.medium('Select Image Source',
                  fontWeight: FontWeight.bold),
              const SizedBox(height: 16),
              ListTile(
                leading: Icon(Icons.photo_library_outlined,
                    color: context.colors.primary),
                title: const Text('Gallery'),
                onTap: () {
                  Get.back();
                  controller.pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: Icon(Icons.camera_alt_outlined,
                    color: context.colors.primary),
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
    final controller = Get.find<AddFoodItemController>();

    return Obx(() {
      final paths = controller.imagePaths;
      if (paths.isEmpty) {
        return GestureDetector(
          onTap: () => _showImagePickerOptions(context, controller),
          child: Container(
            height: 140,
            width: double.infinity,
            decoration: BoxDecoration(
              color: context.isDark
                  ? context.colors.surface.withValues(alpha: 0.1)
                  : context.colors.surface.withValues(alpha: 0.02),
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
          itemCount: paths.length + 1,
          itemBuilder: (context, index) {
            if (index == paths.length) {
              // "+" Add More Button
              return GestureDetector(
                onTap: () => _showImagePickerOptions(context, controller),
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

            final path = paths[index];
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
                      onTap: () => controller.removeImage(index),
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
          },
        ),
      );
    });
  }
}
