import 'package:flutter/material.dart';
import 'package:foodie_admin/core/error/app_error_handler.dart';
import 'package:foodie_admin/core/usecases/usecase.dart';
import 'package:foodie_admin/features/food/domain/usecases/fetch_categories_usecase.dart';
import 'package:foodie_admin/features/food/domain/usecases/fetch_food_items_usecase.dart';
import 'package:foodie_admin/features/food/domain/usecases/update_food_item_availability_usecase.dart';
import 'package:get/get.dart';

class FoodListController extends GetxController {
  final FetchFoodItemsUseCase _fetchFoodItemsUseCase;
  final UpdateFoodItemAvailabilityUseCase _updateFoodItemAvailabilityUseCase;
  final FetchCategoriesUseCase _fetchCategoriesUseCase;

  FoodListController({
    required FetchFoodItemsUseCase fetchFoodItemsUseCase,
    required UpdateFoodItemAvailabilityUseCase updateFoodItemAvailabilityUseCase,
    required FetchCategoriesUseCase fetchCategoriesUseCase,
  })  : _fetchFoodItemsUseCase = fetchFoodItemsUseCase,
        _updateFoodItemAvailabilityUseCase = updateFoodItemAvailabilityUseCase,
        _fetchCategoriesUseCase = fetchCategoriesUseCase;

  // Controllers
  final searchController = TextEditingController();

  // State variables
  final foodItems = <Map<String, dynamic>>[].obs;
  final categories = <Map<String, dynamic>>[].obs;
  
  final isLoading = false.obs;
  final isCategoriesLoading = false.obs;
  
  final searchQuery = ''.obs;
  final selectedCategoryId = RxnString(); // null means "All"
  final highlightedItemId = RxnString();

  @override
  void onInit() {
    super.onInit();
    // Search listener
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim();
    });
    loadData();
  }

  Future<void> loadData() async {
    isLoading.value = true;
    await Future.wait([
      loadCategories(),
      loadFoodItems(),
    ]);
    isLoading.value = false;
  }

  Future<void> loadCategories() async {
    isCategoriesLoading.value = true;
    final result = await _fetchCategoriesUseCase(NoParams());
    result.fold(
      (failure) {
        AppErrorHandler.showFailure(
          failure: failure,
          title: 'Load Categories Failed',
        );
      },
      (data) {
        categories.assignAll(data);
      },
    );
    isCategoriesLoading.value = false;
  }

  Future<void> loadFoodItems() async {
    final result = await _fetchFoodItemsUseCase(NoParams());
    result.fold(
      (failure) {
        AppErrorHandler.showFailure(
          failure: failure,
          title: 'Load Food Items Failed',
        );
      },
      (data) {
        foodItems.assignAll(data);
      },
    );
  }

  // Filtered list getter
  List<Map<String, dynamic>> get filteredFoodItems {
    return foodItems.where((item) {
      // Search Filter
      final name = (item['name'] as String? ?? '').toLowerCase();
      final description = (item['description'] as String? ?? '').toLowerCase();
      final query = searchQuery.value.toLowerCase();
      final matchesSearch = name.contains(query) || description.contains(query);

      // Category Filter
      final matchesCategory = selectedCategoryId.value == null ||
          item['category_id'] == selectedCategoryId.value;

      return matchesSearch && matchesCategory;
    }).toList();
  }

  // Set category filter
  void selectCategory(String? categoryId) {
    selectedCategoryId.value = categoryId;
  }

  // Clear all search and filters
  void clearFilters() {
    searchController.clear();
    searchQuery.value = '';
    selectedCategoryId.value = null;
  }

  // Optimistic toggle for availability
  Future<void> toggleAvailability(String id, bool newStatus) async {
    // 1. Find item index to rollback/modify state
    final index = foodItems.indexWhere((item) => item['id'] == id);
    if (index == -1) return;

    final originalItem = foodItems[index];
    final bool oldStatus = originalItem['is_available'] as bool? ?? false;

    // 2. Perform optimistic update on the local list
    final updatedItem = Map<String, dynamic>.from(originalItem);
    updatedItem['is_available'] = newStatus;
    foodItems[index] = updatedItem;

    // 3. Call usecase to update database
    final result = await _updateFoodItemAvailabilityUseCase(
      UpdateFoodItemAvailabilityParams(id: id, isAvailable: newStatus),
    );

    result.fold(
      (failure) {
        // Rollback on failure
        final rolledBackItem = Map<String, dynamic>.from(originalItem);
        rolledBackItem['is_available'] = oldStatus;
        foodItems[index] = rolledBackItem;

        AppErrorHandler.showFailure(
          failure: failure,
          title: 'Toggle Status Failed',
        );
      },
      (_) {
        // Success: feedback snackbar (optional/subtle)
        Get.showSnackbar(
          GetSnackBar(
            message: 'Availability updated successfully.',
            duration: const Duration(seconds: 1),
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green.shade800.withValues(alpha: 0.9),
            borderRadius: 8,
            margin: const EdgeInsets.all(12),
          ),
        );
      },
    );
  }

  void highlightItem(String id) {
    highlightedItemId.value = id;
    Future.delayed(const Duration(seconds: 3), () {
      if (highlightedItemId.value == id) {
        highlightedItemId.value = null;
      }
    });
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
