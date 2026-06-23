import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_text.dart';
import 'package:foodie_admin/features/food/presentation/controllers/food_list_controller.dart';
import 'package:get/get.dart';

class FoodEmptyState extends StatelessWidget {
  const FoodEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FoodListController>();
    return Obx(() {
      final hasSearchOrFilter = controller.searchQuery.value.isNotEmpty ||
          controller.selectedCategoryId.value != null ||
          controller.selectedDietFilter.value != 'all' ||
          controller.selectedAvailabilityFilter.value != 'all' ||
          controller.selectedPriceFilter.value != 'all' ||
          controller.selectedPrepTimeFilter.value != 'all' ||
          controller.selectedSortOption.value != 'none';

      return Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: context.colors.primary.withValues(alpha: 0.05),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    hasSearchOrFilter
                        ? Icons.search_off_rounded
                        : Icons.restaurant_menu_rounded,
                    size: 64,
                    color: context.colors.primary.withValues(alpha: 0.5),
                  ),
                ),
                const SizedBox(height: 24),
                AppText.medium(
                  hasSearchOrFilter
                      ? 'No Matching Dishes'
                      : 'No Dishes Added Yet',
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
                const SizedBox(height: 8),
                AppText.normal(
                  hasSearchOrFilter
                      ? 'Try adjusting your search query or choosing another category.'
                      : 'Get started by creating a food item using the "+" tab.',
                  textAlign: TextAlign.center,
                  color: context.colors.textSecondary,
                ),
                if (hasSearchOrFilter) ...[
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: controller.clearFilters,
                    icon: const Icon(Icons.refresh_rounded, size: 18),
                    label: const Text('Clear Filters'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.colors.primary,
                      foregroundColor: context.colors.onPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    });
  }
}
