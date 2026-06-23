import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_container.dart';
import 'package:foodie_admin/core/widgets/app_text.dart';
import 'package:foodie_admin/features/food/presentation/controllers/food_list_controller.dart';
import 'package:foodie_admin/features/food/presentation/pages/edit_food_item_page.dart';
import 'package:foodie_admin/features/food/presentation/widgets/common/diet_type_chip.dart';
import 'package:foodie_admin/features/food/presentation/widgets/detail/food_detail_image_header.dart';
import 'package:get/get.dart';

class FoodDetailPage extends StatelessWidget {
  final String itemId;

  const FoodDetailPage({super.key, required this.itemId});

  void _showFeatureComingSoonDialog(BuildContext context, String featureName) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: AppText.medium(
          '$featureName Feature',
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
        content: AppText.normal(
          'The $featureName capability will be fully integrated in the next update.',
          color: context.colors.textSecondary,
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'OK',
              style: TextStyle(
                  color: context.colors.primary, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final listController = Get.find<FoodListController>();

    return Scaffold(
      backgroundColor: context.colors.background,
      body: Obx(() {
        // Find the item reactively from list controller
        final itemIndex =
            listController.foodItems.indexWhere((item) => item['id'] == itemId);
        if (itemIndex == -1) {
          return const Center(
            child: AppText.medium('Dish not found'),
          );
        }

        final item = listController.foodItems[itemIndex];
        final String name = item['name'] as String? ?? 'Unknown Dish';
        final String description = item['description'] as String? ?? '';
        final double price = (item['price'] as num? ?? 0.0).toDouble();
        final bool isVeg = item['is_veg'] as bool? ?? true;
        final bool isAvailable = item['is_available'] as bool? ?? false;
        final int prepTime = item['preparation_time'] as int? ?? 15;
        final String categoryName =
            item['categories']?['name'] as String? ?? 'Uncategorized';

        return Column(
          children: [
            Expanded(
              child: CustomScrollView(
                slivers: [
                  // --- Collapsible Image Header ---
                  FoodDetailImageHeader(item: item),

                  // --- Body Details ---
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20.0, vertical: 16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // --- Tag Line (Category & Diet Type) ---
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: context.colors.primary
                                      .withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: AppText.small(
                                  categoryName.toUpperCase(),
                                  color: context.colors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              // Veg / Non-Veg Indicator Chip
                              DietTypeChip.pill(isVeg: isVeg),
                            ],
                          ),

                          const SizedBox(height: 16),

                          // --- Food Item Name ---
                          AppText.large(
                            name,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: context.colors.textPrimary,
                          ),

                          const SizedBox(height: 20),

                          // --- Details Grid Cards ---
                          Row(
                            children: [
                              // Price Card
                              Expanded(
                                child: AppContainer.card(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 14, horizontal: 16),
                                  borderRadius: BorderRadius.circular(16),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      AppText.small(
                                        'PRICE',
                                        color: context.colors.textSecondary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      const SizedBox(height: 4),
                                      AppText.large(
                                        '₹${price.toStringAsFixed(0)}',
                                        color: context.colors.textPrimary,
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              // Prep Time Card
                              Expanded(
                                child: AppContainer.card(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 14, horizontal: 16),
                                  borderRadius: BorderRadius.circular(16),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      AppText.small(
                                        'PREP TIME',
                                        color: context.colors.textSecondary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.access_time_filled_rounded,
                                            size: 18,
                                            color: context.colors.primary,
                                          ),
                                          const SizedBox(width: 6),
                                          AppText.large(
                                            '$prepTime min',
                                            color: context.colors.textPrimary,
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 24),

                          // --- Description Section ---
                          if (description.isNotEmpty) ...[
                            AppText.medium(
                              'Description',
                              fontWeight: FontWeight.bold,
                              color: context.colors.textPrimary,
                            ),
                            const SizedBox(height: 8),
                            AppContainer(
                              padding: const EdgeInsets.all(14),
                              borderRadius: BorderRadius.circular(12),
                              variant: ContainerVariant.outline,
                              child: AppText.normal(
                                description,
                                color: context.colors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 24),
                          ],

                          // --- Availability Toggles Card ---
                          AppContainer.card(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            borderRadius: BorderRadius.circular(16),
                            child: SwitchListTile.adaptive(
                              contentPadding: EdgeInsets.zero,
                              title: AppText.medium(
                                'Store Availability',
                                fontWeight: FontWeight.bold,
                                color: context.colors.textPrimary,
                              ),
                              subtitle: AppText.small(
                                isAvailable
                                    ? 'Customers can view and order this dish now.'
                                    : 'Dish is temporarily\nout of stock.',
                                color: context.colors.textSecondary,
                              ),
                              secondary: Icon(
                                Icons.storefront_rounded,
                                color: isAvailable
                                    ? context.colors.primary
                                    : context.colors.grey,
                              ),
                              value: isAvailable,
                              activeThumbColor: context.colors.primary,
                              onChanged: (val) {
                                listController.toggleAvailability(itemId, val);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // --- Bottom Navigation Actions (Edit & Delete) ---
            SafeArea(
              child: AppContainer(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: BoxDecoration(
                  color: context.colors.surface,
                  border: Border(
                    top: BorderSide(
                      color: context.colors.border.withValues(alpha: 0.5),
                      width: 0.5,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _showFeatureComingSoonDialog(
                            context, 'Delete Menu Item'),
                        icon: const Icon(Icons.delete_outline_rounded),
                        label: const Text('Delete Item'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: context.colors.primary,
                          side: BorderSide(color: context.colors.primary),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () =>
                            Get.to(() => EditFoodItemPage(item: item)),
                        icon: const Icon(Icons.edit_note_rounded),
                        label: const Text('Edit Details'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: context.colors.primary,
                          foregroundColor: context.colors.onPrimary,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
