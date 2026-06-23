import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_container.dart';
import 'package:foodie_admin/features/food/presentation/controllers/food_list_controller.dart';
import 'package:get/get.dart';

class FoodSearchHeader extends StatelessWidget {
  const FoodSearchHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FoodListController>();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: AppContainer(
        borderRadius: BorderRadius.circular(12),
        child: TextField(
          controller: controller.searchController,
          style: TextStyle(
            fontSize: 14,
            color: context.colors.textPrimary,
          ),
          decoration: InputDecoration(
            hintText: 'Search dishes...',
            prefixIcon: Icon(
              Icons.search_rounded,
              color: context.colors.textSecondary.withValues(alpha: 0.7),
            ),
            suffixIcon: Obx(() {
              if (controller.searchQuery.value.isNotEmpty) {
                return IconButton(
                  icon: const Icon(Icons.clear_rounded, size: 20),
                  onPressed: () {
                    controller.searchController.clear();
                  },
                );
              }
              return const SizedBox.shrink();
            }),
            hintStyle: TextStyle(
              color: context.colors.textSecondary.withValues(alpha: 0.5),
            ),
            filled: true,
            fillColor: context.isDark
                ? const Color.fromARGB(255, 0, 0, 0).withValues(alpha: 0.02)
                : Colors.black.withValues(alpha: 0.01),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: context.colors.border, width: 1),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: context.colors.border, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: context.colors.primary, width: 1.5),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ),
    );
  }
}
