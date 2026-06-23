import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_image.dart';
import 'package:foodie_admin/core/widgets/app_text.dart';
import 'package:foodie_admin/features/food/presentation/controllers/food_list_controller.dart';
import 'package:foodie_admin/features/food/presentation/pages/food_detail_page.dart';
import 'package:foodie_admin/features/food/presentation/widgets/common/diet_type_chip.dart';
import 'package:get/get.dart';

class FoodItemCard extends StatelessWidget {
  final Map<String, dynamic> item;

  const FoodItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FoodListController>();
    final String? rawImageUrl = item['image_url'] as String?;
    final String? imageUrl =
        rawImageUrl != null && rawImageUrl.trim().isNotEmpty
            ? rawImageUrl
                .split(',')
                .firstWhere((url) => url.trim().isNotEmpty, orElse: () => '')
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
      final bool isHighlighted =
          controller.highlightedItemId.value == item['id'];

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
              color: isHighlighted
                  ? context.colors.primary
                  : context.colors.border.withValues(alpha: 0.5),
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
                        DietTypeChip.square(isVeg: isVeg),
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
                        Expanded(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AppText.medium(
                                '₹${price.toStringAsFixed(0)}',
                                fontWeight: FontWeight.bold,
                                color: context.colors.textPrimary,
                                fontSize: 15,
                              ),
                              const SizedBox(width: 6),
                              Container(
                                width: 4,
                                height: 4,
                                decoration: BoxDecoration(
                                  color: context.colors.textSecondary
                                      .withValues(alpha: 0.5),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Icon(
                                Icons.access_time_filled_rounded,
                                size: 13,
                                color: context.colors.textSecondary
                                    .withValues(alpha: 0.7),
                              ),
                              const SizedBox(width: 3),
                              Flexible(
                                child: AppText.small(
                                  '$prepTime min',
                                  color: context.colors.textSecondary,
                                  fontSize: 12,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),

                        // Availability Switch
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AppText.small(
                              isAvailable ? 'Available' : 'Unavailable',
                              color: isAvailable
                                  ? context.colors.success
                                  : context.colors.textSecondary,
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
                                    controller.toggleAvailability(
                                        item['id'] as String, val);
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
