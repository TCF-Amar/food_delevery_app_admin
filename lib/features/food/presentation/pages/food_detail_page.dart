import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_container.dart';
import 'package:foodie_admin/core/widgets/app_image.dart';
import 'package:foodie_admin/core/widgets/app_text.dart';
import 'package:foodie_admin/features/food/presentation/controllers/food_list_controller.dart';
import 'package:foodie_admin/features/food/presentation/pages/edit_food_item_page.dart';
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
    final activeImageIndex = 0.obs;
    final pageController = PageController();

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
        final String? imageUrl = item['image_url'] as String?;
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
                  SliverAppBar(
                    expandedHeight: 300,
                    pinned: true,
                    backgroundColor: context.colors.background,
                    elevation: 0,
                    leading: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CircleAvatar(
                        backgroundColor:
                            context.colors.background.withValues(alpha: 0.8),
                        child: IconButton(
                          icon: Icon(Icons.arrow_back_rounded,
                              color: context.colors.textPrimary),
                          onPressed: () => Get.back(),
                        ),
                      ),
                    ),
                    actions: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 4.0),
                        child: CircleAvatar(
                          backgroundColor:
                              context.colors.background.withValues(alpha: 0.8),
                          child: IconButton(
                            icon: Icon(Icons.edit_outlined,
                                color: context.colors.primary),
                            onPressed: () => Get.to(() => EditFoodItemPage(item: item)),
                          ),
                        ),
                      ),
                    ],
                    flexibleSpace: FlexibleSpaceBar(
                      background: Builder(
                        builder: (context) {
                          final List<String> urls = imageUrl != null && imageUrl.trim().isNotEmpty
                              ? imageUrl.split(',').where((url) => url.isNotEmpty).toList()
                              : [];
                          
                          if (urls.isEmpty) {
                            return Container(
                              color: context.colors.border.withValues(alpha: 0.3),
                              child: Icon(
                                Icons.restaurant_menu_rounded,
                                size: 80,
                                color: context.colors.textSecondary.withValues(alpha: 0.5),
                              ),
                            );
                          }

                          if (urls.length == 1) {
                            return AppImage.network(
                              urls.first,
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            );
                          }

                          return Stack(
                            children: [
                              Positioned.fill(
                                child: PageView.builder(
                                  controller: pageController,
                                  itemCount: urls.length,
                                  onPageChanged: (index) => activeImageIndex.value = index,
                                  itemBuilder: (context, index) {
                                    return AppImage.network(
                                      urls[index],
                                      width: double.infinity,
                                      height: double.infinity,
                                      fit: BoxFit.cover,
                                    );
                                  },
                                ),
                              ),
                              Positioned(
                                bottom: 16,
                                left: 0,
                                right: 0,
                                child: Obx(() {
                                  final activeIndex = activeImageIndex.value;
                                  return Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: List.generate(urls.length, (dotIndex) {
                                      return AnimatedContainer(
                                        duration: const Duration(milliseconds: 250),
                                        margin: const EdgeInsets.symmetric(horizontal: 4),
                                        height: 8,
                                        width: activeIndex == dotIndex ? 20 : 8,
                                        decoration: BoxDecoration(
                                          color: activeIndex == dotIndex
                                              ? context.colors.primary
                                              : Colors.white.withValues(alpha: 0.6),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                      );
                                    }),
                                  );
                                }),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),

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
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: isVeg
                                      ? context.colors.success
                                          .withValues(alpha: 0.1)
                                      : context.colors.primary
                                          .withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: isVeg
                                        ? context.colors.success
                                            .withValues(alpha: 0.1)
                                        : context.colors.primary
                                            .withValues(alpha: 0.1),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 8,
                                      height: 8,
                                      decoration: BoxDecoration(
                                        color: isVeg
                                            ? context.colors.success
                                            // .withValues(alpha: 0.1)
                                            : context.colors.primary,
                                        // .withValues(alpha: 0.1),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    AppText.small(
                                      isVeg ? 'VEGETARIAN' : 'NON-VEGETARIAN',
                                      color: isVeg
                                          ? context.colors.success
                                          : context.colors.primary,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 10,
                                    ),
                                  ],
                                ),
                              ),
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
                                // height: 1.5,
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
                                    : 'Dish is temporarily out of stock.',
                                color: context.colors.textSecondary,
                              ),
                              secondary: Icon(
                                Icons.storefront_rounded,
                                color: isAvailable
                                    ? context.colors.primary
                                    : context.colors.background,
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
                        onPressed: () => Get.to(() => EditFoodItemPage(item: item)),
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
