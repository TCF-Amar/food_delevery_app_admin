import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_container.dart';
import 'package:foodie_admin/core/widgets/app_image.dart';
import 'package:foodie_admin/core/widgets/app_text.dart';
import 'package:foodie_admin/features/food/presentation/controllers/food_list_controller.dart';
import 'package:foodie_admin/features/food/presentation/pages/food_detail_page.dart';
import 'package:get/get.dart';

class FoodListPage extends GetView<FoodListController> {
  const FoodListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: AppText.large(
          'Menu List',
          color: context.colors.textPrimary,
        ),
        centerTitle: false,
        actions: [
          // Total items count indicator badge
          Obx(() {
            final count = controller.foodItems.length;
            return Container(
              margin: const EdgeInsets.only(right: 16, top: 12, bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: context.colors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: AppText.small(
                  '$count Items',
                  color: context.colors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.loadData,
          color: context.colors.primary,
          child: Column(
            children: [
              // Sticky search and filter header
              _buildSearchHeader(context),
              
              // Category horizontal filter pills
              _buildCategoryFilters(context),

              const SizedBox(height: 8),

              // Main list of food items
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value && controller.foodItems.isEmpty) {
                    return Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(context.colors.primary),
                      ),
                    );
                  }

                  final items = controller.filteredFoodItems;

                  if (items.isEmpty) {
                    return _buildEmptyState(context);
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return _buildFoodItemCard(context, item);
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Header Search Bar ---
  Widget _buildSearchHeader(BuildContext context) {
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
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ),
    );
  }

  // --- Category Filters Pills ---
  Widget _buildCategoryFilters(BuildContext context) {
    return Obx(() {
      if (controller.isCategoriesLoading.value && controller.categories.isEmpty) {
        return const SizedBox(
          height: 48,
          child: Center(
            child: SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
        );
      }

      final cats = controller.categories;
      return SizedBox(
        height: 48,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          itemCount: cats.length + 1,
          itemBuilder: (context, index) {
            final isAll = index == 0;
            final String? catId = isAll ? null : cats[index - 1]['id'] as String?;
            final String catName = isAll ? 'All' : cats[index - 1]['name'] as String? ?? '';
            final isSelected = controller.selectedCategoryId.value == catId;

            return Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: ChoiceChip(
                label: AppText(
                  catName,
                  color: isSelected ? context.colors.onPrimary : context.colors.textSecondary,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 13,
                ),
                selected: isSelected,
                onSelected: (selected) {
                  if (selected) {
                    controller.selectCategory(catId);
                  }
                },
                selectedColor: context.colors.primary,
                backgroundColor: context.colors.surface,
                checkmarkColor: context.colors.onPrimary,
                showCheckmark: false,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(
                    color: isSelected ? Colors.transparent : context.colors.border,
                    width: 1,
                  ),
                ),
              ),
            );
          },
        ),
      );
    });
  }

  // --- Empty State ---
  Widget _buildEmptyState(BuildContext context) {
    final hasSearchOrFilter = controller.searchQuery.value.isNotEmpty ||
        controller.selectedCategoryId.value != null;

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
                  hasSearchOrFilter ? Icons.search_off_rounded : Icons.restaurant_menu_rounded,
                  size: 64,
                  color: context.colors.primary.withValues(alpha: 0.5),
                ),
              ),
              const SizedBox(height: 24),
              AppText.medium(
                hasSearchOrFilter ? 'No Matching Dishes' : 'No Dishes Added Yet',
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
  }

  // --- Food Item Card ---
  Widget _buildFoodItemCard(BuildContext context, Map<String, dynamic> item) {
    final String? rawImageUrl = item['image_url'] as String?;
    final String? imageUrl = rawImageUrl != null && rawImageUrl.trim().isNotEmpty
        ? rawImageUrl.split(',').firstWhere((url) => url.trim().isNotEmpty, orElse: () => '')
        : null;
    final String name = item['name'] as String? ?? 'Unknown Dish';
    final String description = item['description'] as String? ?? '';
    final double price = (item['price'] as num? ?? 0.0).toDouble();
    final bool isVeg = item['is_veg'] as bool? ?? true;
    final bool isAvailable = item['is_available'] as bool? ?? false;
    final int prepTime = item['preparation_time'] as int? ?? 15;
    final String categoryName =
        item['categories']?['name'] as String? ?? 'Uncategorized';

    return Obx(() {
      final bool isHighlighted = controller.highlightedItemId.value == item['id'];

      return GestureDetector(
        onTap: () => Get.to(() => FoodDetailPage(itemId: item['id'] as String)),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isHighlighted
                ? context.colors.primary.withValues(alpha: 0.08)
                : context.colors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isHighlighted ? context.colors.primary : context.colors.border.withValues(alpha: 0.5),
              width: isHighlighted ? 2.0 : 0.5,
            ),
            boxShadow: [
              BoxShadow(
                color: isHighlighted 
                    ? context.colors.primary.withValues(alpha: 0.15)
                    : Colors.black.withValues(alpha: 0.05),
                blurRadius: isHighlighted ? 12 : 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left: Image
            if (imageUrl != null && imageUrl.isNotEmpty)
              AppImage.network(
                imageUrl,
                width: 90,
                height: 90,
                borderRadius: BorderRadius.circular(12),
                fit: BoxFit.cover,
              )
            else
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: context.colors.border.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.fastfood_outlined,
                  size: 32,
                  color: context.colors.textSecondary.withValues(alpha: 0.5),
                ),
              ),

            const SizedBox(width: 14),

            // Right: Content Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top line: Veg badge & Name
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Veg/Non-veg Indian Food Standard Badge
                      Container(
                        margin: const EdgeInsets.only(top: 3, right: 6),
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: isVeg ? const Color(0xFF2E7D32) : const Color(0xFFC62828),
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(2),
                        ),
                        padding: const EdgeInsets.all(2.5),
                        child: Container(
                          decoration: BoxDecoration(
                            color: isVeg ? const Color(0xFF2E7D32) : const Color(0xFFC62828),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      Expanded(
                        child: AppText.medium(
                          name,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 2),

                  // Category and description
                  AppText.small(
                    categoryName,
                    color: context.colors.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                  ),

                  if (description.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    AppText.small(
                      description,
                      color: context.colors.textSecondary,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      fontSize: 12,
                    ),
                  ],

                  const SizedBox(height: 8),

                  // Bottom line: Price, prepTime, & Switch
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          AppText.medium(
                            '₹${price.toStringAsFixed(0)}',
                            fontWeight: FontWeight.bold,
                            color: context.colors.textPrimary,
                            fontSize: 15,
                          ),
                          const SizedBox(width: 8),
                          Container(
                            width: 4,
                            height: 4,
                            decoration: BoxDecoration(
                              color: context.colors.textSecondary.withValues(alpha: 0.5),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            Icons.access_time_filled_rounded,
                            size: 13,
                            color: context.colors.textSecondary.withValues(alpha: 0.7),
                          ),
                          const SizedBox(width: 3),
                          AppText.small(
                            '$prepTime min',
                            color: context.colors.textSecondary,
                            fontSize: 12,
                          ),
                        ],
                      ),
                      
                      // Availability Switch
                      Row(
                        children: [
                          AppText.small(
                            isAvailable ? 'Available' : 'Unavailable',
                            color: isAvailable ? context.colors.success : context.colors.textSecondary,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                          const SizedBox(width: 4),
                          SizedBox(
                            height: 24,
                            width: 40,
                            child: FittedBox(
                              fit: BoxFit.fill,
                              child: Switch.adaptive(
                                value: isAvailable,
                                activeThumbColor: context.colors.primary,
                                onChanged: (val) {
                                  controller.toggleAvailability(item['id'] as String, val);
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  });
}
}
