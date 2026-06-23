import 'dart:io';
import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_image.dart';
import 'package:foodie_admin/core/widgets/app_text.dart';
import 'package:foodie_admin/features/food/presentation/controllers/edit_food_item_controller.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditFoodImageGallery extends StatelessWidget {
  const EditFoodImageGallery({super.key});

  void _showImagePickerOptions(
      BuildContext context, EditFoodItemController controller) {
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
    final controller = Get.find<EditFoodItemController>();

    return Obx(() {
      final originalCount = controller.originalImageUrls.length;
      final newCount = controller.newImagePaths.length;
      final totalCount = originalCount + newCount;

      if (totalCount == 0) {
        return GestureDetector(
          onTap: () => _showImagePickerOptions(context, controller),
          child: Container(
            height: 140,
            width: double.infinity,
            decoration: BoxDecoration(
              color: context.isDark
                  ? context.colors.black.withValues(alpha: 0.1)
                  : context.colors.black.withValues(alpha: 0.02),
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
                onTap: () => _showImagePickerOptions(context, controller),
                child: Container(
                  width: 110,
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    color: context.isDark
                        ? context.colors.black.withValues(alpha: 0.1)
                        : context.colors.black.withValues(alpha: 0.02),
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
                          decoration: BoxDecoration(
                            color: context.colors.black.withValues(alpha: 0.5),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.close_rounded,
                            color: context.colors.white,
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
                          decoration: BoxDecoration(
                            color: context.colors.black.withValues(alpha: 0.5),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.close_rounded,
                            color: context.colors.white,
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
    });
  }
}
