import 'dart:io';
import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_text.dart';
import 'package:foodie_admin/features/food/presentation/controllers/food_list_controller.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class FoodCategoryFilters extends StatelessWidget {
  const FoodCategoryFilters({super.key});

  static void showFilterBottomSheet(
      BuildContext context, FoodListController controller) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const AppText.medium(
                      'Filter & Sort Options',
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => Get.back(),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Diet Filter
                const AppText.small('DIET TYPE', fontWeight: FontWeight.bold),
                const SizedBox(height: 8),
                Obx(() => Row(
                      children: [
                        _buildFilterOption(
                          context: context,
                          label: 'All',
                          isSelected:
                              controller.selectedDietFilter.value == 'all',
                          onTap: () =>
                              controller.selectedDietFilter.value = 'all',
                        ),
                        const SizedBox(width: 8),
                        _buildFilterOption(
                          context: context,
                          label: 'Veg',
                          isSelected:
                              controller.selectedDietFilter.value == 'veg',
                          onTap: () =>
                              controller.selectedDietFilter.value = 'veg',
                        ),
                        const SizedBox(width: 8),
                        _buildFilterOption(
                          context: context,
                          label: 'Non-Veg',
                          isSelected:
                              controller.selectedDietFilter.value == 'non-veg',
                          onTap: () =>
                              controller.selectedDietFilter.value = 'non-veg',
                        ),
                      ],
                    )),
                const SizedBox(height: 16),

                // Availability Filter
                const AppText.small('AVAILABILITY',
                    fontWeight: FontWeight.bold),
                const SizedBox(height: 8),
                Obx(() => Row(
                      children: [
                        _buildFilterOption(
                          context: context,
                          label: 'All',
                          isSelected:
                              controller.selectedAvailabilityFilter.value ==
                                  'all',
                          onTap: () => controller
                              .selectedAvailabilityFilter.value = 'all',
                        ),
                        const SizedBox(width: 8),
                        _buildFilterOption(
                          context: context,
                          label: 'Available',
                          isSelected:
                              controller.selectedAvailabilityFilter.value ==
                                  'available',
                          onTap: () => controller
                              .selectedAvailabilityFilter.value = 'available',
                        ),
                        const SizedBox(width: 8),
                        _buildFilterOption(
                          context: context,
                          label: 'Out of Stock',
                          isSelected:
                              controller.selectedAvailabilityFilter.value ==
                                  'unavailable',
                          onTap: () => controller
                              .selectedAvailabilityFilter.value = 'unavailable',
                        ),
                      ],
                    )),
                const SizedBox(height: 16),

                // Price Filter
                const AppText.small('PRICE RANGE', fontWeight: FontWeight.bold),
                const SizedBox(height: 8),
                Obx(() => SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildFilterOption(
                            context: context,
                            label: 'All',
                            isSelected:
                                controller.selectedPriceFilter.value == 'all',
                            onTap: () =>
                                controller.selectedPriceFilter.value = 'all',
                          ),
                          const SizedBox(width: 8),
                          _buildFilterOption(
                            context: context,
                            label: 'Under ₹150',
                            isSelected: controller.selectedPriceFilter.value ==
                                'under_150',
                            onTap: () => controller.selectedPriceFilter.value =
                                'under_150',
                          ),
                          const SizedBox(width: 8),
                          _buildFilterOption(
                            context: context,
                            label: '₹150 - ₹300',
                            isSelected: controller.selectedPriceFilter.value ==
                                '150_300',
                            onTap: () => controller.selectedPriceFilter.value =
                                '150_300',
                          ),
                          const SizedBox(width: 8),
                          _buildFilterOption(
                            context: context,
                            label: 'Over ₹300',
                            isSelected: controller.selectedPriceFilter.value ==
                                'over_300',
                            onTap: () => controller.selectedPriceFilter.value =
                                'over_300',
                          ),
                        ],
                      ),
                    )),
                const SizedBox(height: 16),

                // Prep Time Filter
                const AppText.small('PREPARATION TIME',
                    fontWeight: FontWeight.bold),
                const SizedBox(height: 8),
                Obx(() => SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildFilterOption(
                            context: context,
                            label: 'All',
                            isSelected:
                                controller.selectedPrepTimeFilter.value ==
                                    'all',
                            onTap: () =>
                                controller.selectedPrepTimeFilter.value = 'all',
                          ),
                          const SizedBox(width: 8),
                          _buildFilterOption(
                            context: context,
                            label: 'Under 15m',
                            isSelected:
                                controller.selectedPrepTimeFilter.value ==
                                    'under_15',
                            onTap: () => controller
                                .selectedPrepTimeFilter.value = 'under_15',
                          ),
                          const SizedBox(width: 8),
                          _buildFilterOption(
                            context: context,
                            label: '15m - 30m',
                            isSelected:
                                controller.selectedPrepTimeFilter.value ==
                                    '15_30',
                            onTap: () => controller
                                .selectedPrepTimeFilter.value = '15_30',
                          ),
                          const SizedBox(width: 8),
                          _buildFilterOption(
                            context: context,
                            label: 'Over 30m',
                            isSelected:
                                controller.selectedPrepTimeFilter.value ==
                                    'over_30',
                            onTap: () => controller
                                .selectedPrepTimeFilter.value = 'over_30',
                          ),
                        ],
                      ),
                    )),
                const SizedBox(height: 16),

                // Sorting Filter
                const AppText.small('SORT BY', fontWeight: FontWeight.bold),
                const SizedBox(height: 8),
                Obx(() => SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildFilterOption(
                            context: context,
                            label: 'None',
                            isSelected:
                                controller.selectedSortOption.value == 'none',
                            onTap: () =>
                                controller.selectedSortOption.value = 'none',
                          ),
                          const SizedBox(width: 8),
                          _buildFilterOption(
                            context: context,
                            label: 'Name: A to Z',
                            isSelected: controller.selectedSortOption.value ==
                                'name_asc',
                            onTap: () => controller.selectedSortOption.value =
                                'name_asc',
                          ),
                          const SizedBox(width: 8),
                          _buildFilterOption(
                            context: context,
                            label: 'Name: Z to A',
                            isSelected: controller.selectedSortOption.value ==
                                'name_desc',
                            onTap: () => controller.selectedSortOption.value =
                                'name_desc',
                          ),
                          const SizedBox(width: 8),
                          _buildFilterOption(
                            context: context,
                            label: 'Price: L to H',
                            isSelected: controller.selectedSortOption.value ==
                                'price_asc',
                            onTap: () => controller.selectedSortOption.value =
                                'price_asc',
                          ),
                          const SizedBox(width: 8),
                          _buildFilterOption(
                            context: context,
                            label: 'Price: H to L',
                            isSelected: controller.selectedSortOption.value ==
                                'price_desc',
                            onTap: () => controller.selectedSortOption.value =
                                'price_desc',
                          ),
                          const SizedBox(width: 8),
                          _buildFilterOption(
                            context: context,
                            label: 'Prep Time: Fast to Slow',
                            isSelected: controller.selectedSortOption.value ==
                                    'prep_time_asc' ||
                                controller.selectedSortOption.value ==
                                    'prep_time',
                            onTap: () => controller.selectedSortOption.value =
                                'prep_time_asc',
                          ),
                          const SizedBox(width: 8),
                          _buildFilterOption(
                            context: context,
                            label: 'Prep Time: Slow to Fast',
                            isSelected: controller.selectedSortOption.value ==
                                'prep_time_desc',
                            onTap: () => controller.selectedSortOption.value =
                                'prep_time_desc',
                          ),
                        ],
                      ),
                    )),
                const SizedBox(height: 24),

                // Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          controller.clearFilters();
                          Get.back();
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: context.colors.primary,
                          side: BorderSide(color: context.colors.primary),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Reset'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Get.back(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: context.colors.primary,
                          foregroundColor: context.colors.onPrimary,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Apply'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static void showAddCategoryDialog(
      BuildContext context, FoodListController controller) {
    final textController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    final pickedImagePath = RxnString();
    final ImagePicker picker = ImagePicker();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: context.colors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: AppText.medium(
          'Add New Category',
          fontWeight: FontWeight.bold,
          color: context.colors.textPrimary,
        ),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Obx(() {
                final path = pickedImagePath.value;
                return GestureDetector(
                  onTap: () async {
                    final file = await picker.pickImage(
                      source: ImageSource.gallery,
                      imageQuality: 85,
                      maxWidth: 800,
                    );
                    if (file != null) {
                      pickedImagePath.value = file.path;
                    }
                  },
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: context.colors.border.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: context.colors.border),
                    ),
                    child: path != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(11),
                            child: Image.file(
                              File(path),
                              fit: BoxFit.cover,
                            ),
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add_a_photo_outlined, color: context.colors.primary),
                              const SizedBox(height: 4),
                              const AppText.small('Optional Image', fontSize: 10),
                            ],
                          ),
                  ),
                );
              }),
              const SizedBox(height: 16),
              TextFormField(
                controller: textController,
                style: TextStyle(color: context.colors.textPrimary),
                decoration: InputDecoration(
                  hintText: 'Enter category name',
                  hintStyle: TextStyle(
                      color: context.colors.textSecondary.withValues(alpha: 0.5)),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: context.colors.border),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: context.colors.primary),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a name';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: AppText(
              'Cancel',
              color: context.colors.textSecondary,
              fontWeight: FontWeight.bold,
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                final name = textController.text.trim();
                controller.createCategory(name, imagePath: pickedImagePath.value);
                Get.back();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: context.colors.primary,
              foregroundColor: context.colors.onPrimary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const AppText(
              'Create',
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildFilterOption({
    required BuildContext context,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return ChoiceChip(
      label: AppText(
        label,
        color: isSelected
            ? context.colors.onPrimary
            : context.colors.textSecondary,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        fontSize: 12,
      ),
      selected: isSelected,
      onSelected: (_) => onTap(),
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
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FoodListController>();
    return Obx(() {
      if (controller.isCategoriesLoading.value &&
          controller.categories.isEmpty) {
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
      final selectedId = controller.selectedCategoryId.value;

      return SizedBox(
        height: 48,
        child: Row(
          children: [
            Flexible(
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                children: List.generate(cats.length + 1, (index) {
                  final isAll = index == 0;
                  final String? catId =
                      isAll ? null : cats[index - 1]['id'] as String?;
                  final String catName =
                      isAll ? 'All' : cats[index - 1]['name'] as String? ?? '';
                  final isSelected = selectedId == catId;

                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      label: AppText(
                        catName,
                        color: isSelected
                            ? context.colors.onPrimary
                            : context.colors.textSecondary,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                        fontSize: 13,
                      ),
                      selected: isSelected,
                      onSelected: (selected) {
                        if (selected) {
                          controller.selectCategory(catId);
                        } else {
                          controller.selectCategory(null);
                        }
                      },
                      selectedColor: context.colors.primary,
                      backgroundColor: context.colors.surface,
                      checkmarkColor: context.colors.onPrimary,
                      showCheckmark: false,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: isSelected
                              ? Colors.transparent
                              : context.colors.border,
                          width: 1,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: ChoiceChip(
                label: Icon(
                  Icons.add,
                  color: context.colors.textSecondary,
                  size: 20,
                ),
                selected: false,
                onSelected: (selected) {
                  if (selected) {
                    showAddCategoryDialog(context, controller);
                  }
                },
                selectedColor: context.colors.primary,
                backgroundColor: context.colors.surface,
                checkmarkColor: context.colors.onPrimary,
                showCheckmark: false,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(
                    color: context.colors.border,
                    width: 1,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: ChoiceChip(
                
                label: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.tune_rounded,
                      size: 16,
                      color: context.colors.textSecondary,
                    ),
                  ],
                ),
                selected: false,
                onSelected: (selected) {
                  if (selected) {
                     showFilterBottomSheet(context, controller);
                  }
                },
                selectedColor: context.colors.primary,
                backgroundColor: context.colors.surface,
                checkmarkColor: context.colors.onPrimary,
                showCheckmark: false,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(
                    color: context.colors.border,
                    width: 1,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
