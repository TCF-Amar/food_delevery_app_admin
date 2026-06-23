import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_image.dart';
import 'package:foodie_admin/features/food/presentation/pages/edit_food_item_page.dart';
import 'package:get/get.dart';

class FoodDetailImageHeader extends StatelessWidget {
  final Map<String, dynamic> item;

  const FoodDetailImageHeader({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final activeImageIndex = 0.obs;
    final pageController = PageController();
    final String? imageUrl = item['image_url'] as String?;

    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      backgroundColor: context.colors.background,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CircleAvatar(
          backgroundColor: context.colors.background.withValues(alpha: 0.8),
          child: IconButton(
            icon: Icon(Icons.arrow_back_rounded,
                color: context.colors.textPrimary),
            onPressed: () => Get.back(),
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
          child: CircleAvatar(
            backgroundColor: context.colors.background.withValues(alpha: 0.8),
            child: IconButton(
              icon: Icon(Icons.edit_outlined, color: context.colors.primary),
              onPressed: () => Get.to(() => EditFoodItemPage(item: item)),
            ),
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Builder(
          builder: (context) {
            final List<String> urls =
                imageUrl != null && imageUrl.trim().isNotEmpty
                    ? imageUrl
                        .split(',')
                        .where((url) => url.isNotEmpty)
                        .toList()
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
                                : context.colors.white.withValues(alpha: 0.6),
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
    );
  }
}
