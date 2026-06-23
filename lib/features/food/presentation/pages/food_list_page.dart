import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_text.dart';
import 'package:foodie_admin/features/food/presentation/controllers/food_list_controller.dart';
import 'package:foodie_admin/features/food/presentation/widgets/list/food_category_filters.dart';
import 'package:foodie_admin/features/food/presentation/widgets/list/food_empty_state.dart';
import 'package:foodie_admin/features/food/presentation/widgets/list/food_item_card.dart';
import 'package:foodie_admin/features/food/presentation/widgets/list/food_search_header.dart';
import 'package:foodie_admin/features/dashboard/presentation/controllers/dashboard_controller.dart';
import 'package:get/get.dart';

class FoodListPage extends GetView<FoodListController> {
  const FoodListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: AppBar(
        backgroundColor: context.colors.transparent,
        surfaceTintColor: context.colors.transparent,
        elevation: 0,
        title: AppText.large(
          'Menu List',
          color: context.colors.textPrimary,
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: Icon(Icons.tune_rounded, color: context.colors.textPrimary),
            tooltip: 'Filters',
            onPressed: () => FoodCategoryFilters.showFilterBottomSheet(
                context, controller),
          ),
          PopupMenuButton<String>(
            icon: Icon(Icons.add_rounded, color: context.colors.textPrimary),
            tooltip: 'Add Option',
            onSelected: (value) {
              if (value == 'category') {
                FoodCategoryFilters.showAddCategoryDialog(context, controller);
              } else if (value == 'food') {
                Get.find<DashboardController>().changeTab(2);
              }
            },
            itemBuilder: (BuildContext context) => [
              PopupMenuItem(
                value: 'food',
                child: Row(
                  children: [
                    Icon(Icons.fastfood_rounded, color: context.colors.textSecondary, size: 20),
                    const SizedBox(width: 8),
                    AppText('Add Food Item', color: context.colors.textPrimary),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'category',
                child: Row(
                  children: [
                    Icon(Icons.category_rounded, color: context.colors.textSecondary, size: 20),
                    const SizedBox(width: 8),
                    AppText('Add Category', color: context.colors.textPrimary),
                  ],
                ),
              ),
            ],
          ),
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
              const FoodSearchHeader(),

              // Category horizontal filter pills
              const FoodCategoryFilters(),

              const SizedBox(height: 8),

              // Main list of food items
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value &&
                      controller.foodItems.isEmpty) {
                    return Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                            context.colors.primary),
                      ),
                    );
                  }

                  final items = controller.filteredFoodItems;

                  if (items.isEmpty) {
                    return const FoodEmptyState();
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return FoodItemCard(item: item);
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
}
