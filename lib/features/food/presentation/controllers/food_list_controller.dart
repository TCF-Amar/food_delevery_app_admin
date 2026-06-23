import 'package:flutter/material.dart';
import 'package:foodie_admin/core/error/app_error_handler.dart';
import 'package:foodie_admin/core/usecases/usecase.dart';
import 'package:foodie_admin/core/utils/app_snackbar.dart';
import 'package:foodie_admin/features/food/domain/usecases/create_category_usecase.dart';
import 'package:foodie_admin/features/food/domain/usecases/fetch_categories_usecase.dart';
import 'package:foodie_admin/features/food/domain/usecases/fetch_food_items_usecase.dart';
import 'package:foodie_admin/features/food/domain/usecases/update_food_item_availability_usecase.dart';
import 'package:get/get.dart';

class FoodListController extends GetxController {
  final FetchFoodItemsUseCase _fetchFoodItemsUseCase;
  final UpdateFoodItemAvailabilityUseCase _updateFoodItemAvailabilityUseCase;
  final FetchCategoriesUseCase _fetchCategoriesUseCase;
  final CreateCategoryUseCase _createCategoryUseCase;

  FoodListController({
    required FetchFoodItemsUseCase fetchFoodItemsUseCase,
    required UpdateFoodItemAvailabilityUseCase updateFoodItemAvailabilityUseCase,
    required FetchCategoriesUseCase fetchCategoriesUseCase,
    required CreateCategoryUseCase createCategoryUseCase,
  })  : _fetchFoodItemsUseCase = fetchFoodItemsUseCase,
        _updateFoodItemAvailabilityUseCase = updateFoodItemAvailabilityUseCase,
        _fetchCategoriesUseCase = fetchCategoriesUseCase,
        _createCategoryUseCase = createCategoryUseCase;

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

  // Advanced filters state
  final selectedDietFilter = 'all'.obs; // 'all', 'veg', 'non-veg'
  final selectedAvailabilityFilter = 'all'.obs; // 'all', 'available', 'unavailable'
  final selectedPriceFilter = 'all'.obs; // 'all', 'under_150', '150_300', 'over_300'
  final selectedPrepTimeFilter = 'all'.obs; // 'all', 'under_15', '15_30', 'over_30'
  final selectedSortOption = 'none'.obs; // 'none', 'name_asc', 'name_desc', 'price_asc', 'price_desc', 'prep_time_asc', 'prep_time_desc'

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
    var items = foodItems.where((item) {
      // Search Filter
      final name = (item['name'] as String? ?? '').toLowerCase();
      final description = (item['description'] as String? ?? '').toLowerCase();
      final query = searchQuery.value.toLowerCase();
      final matchesSearch = name.contains(query) || description.contains(query);

      // Category Filter
      final matchesCategory = selectedCategoryId.value == null ||
          item['category_id'] == selectedCategoryId.value;

      // Diet Filter
      bool matchesDiet = true;
      if (selectedDietFilter.value == 'veg') {
        matchesDiet = item['is_veg'] as bool? ?? false;
      } else if (selectedDietFilter.value == 'non-veg') {
        matchesDiet = !(item['is_veg'] as bool? ?? true);
      }

      // Availability Filter
      bool matchesAvailability = true;
      if (selectedAvailabilityFilter.value == 'available') {
        matchesAvailability = item['is_available'] as bool? ?? false;
      } else if (selectedAvailabilityFilter.value == 'unavailable') {
        matchesAvailability = !(item['is_available'] as bool? ?? true);
      }

      // Price Filter
      bool matchesPrice = true;
      final price = (item['price'] as num? ?? 0.0).toDouble();
      if (selectedPriceFilter.value == 'under_150') {
        matchesPrice = price < 150.0;
      } else if (selectedPriceFilter.value == '150_300') {
        matchesPrice = price >= 150.0 && price <= 300.0;
      } else if (selectedPriceFilter.value == 'over_300') {
        matchesPrice = price > 300.0;
      }

      // Prep Time Filter
      bool matchesPrepTime = true;
      final prepTime = (item['preparation_time'] as num? ?? 0).toInt();
      if (selectedPrepTimeFilter.value == 'under_15') {
        matchesPrepTime = prepTime < 15;
      } else if (selectedPrepTimeFilter.value == '15_30') {
        matchesPrepTime = prepTime >= 15 && prepTime <= 30;
      } else if (selectedPrepTimeFilter.value == 'over_30') {
        matchesPrepTime = prepTime > 30;
      }

      return matchesSearch &&
          matchesCategory &&
          matchesDiet &&
          matchesAvailability &&
          matchesPrice &&
          matchesPrepTime;
    }).toList();

    // Sort Items
    if (selectedSortOption.value == 'name_asc') {
      items.sort((a, b) => (a['name'] as String? ?? '')
          .toLowerCase()
          .compareTo((b['name'] as String? ?? '').toLowerCase()));
    } else if (selectedSortOption.value == 'name_desc') {
      items.sort((a, b) => (b['name'] as String? ?? '')
          .toLowerCase()
          .compareTo((a['name'] as String? ?? '').toLowerCase()));
    } else if (selectedSortOption.value == 'price_asc') {
      items.sort((a, b) => ((a['price'] as num? ?? 0).toDouble())
          .compareTo((b['price'] as num? ?? 0).toDouble()));
    } else if (selectedSortOption.value == 'price_desc') {
      items.sort((a, b) => ((b['price'] as num? ?? 0).toDouble())
          .compareTo((a['price'] as num? ?? 0).toDouble()));
    } else if (selectedSortOption.value == 'prep_time_asc' ||
        selectedSortOption.value == 'prep_time') {
      items.sort((a, b) => ((a['preparation_time'] as num? ?? 0).toInt())
          .compareTo((b['preparation_time'] as num? ?? 0).toInt()));
    } else if (selectedSortOption.value == 'prep_time_desc') {
      items.sort((a, b) => ((b['preparation_time'] as num? ?? 0).toInt())
          .compareTo((a['preparation_time'] as num? ?? 0).toInt()));
    }

    return items;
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
    selectedDietFilter.value = 'all';
    selectedAvailabilityFilter.value = 'all';
    selectedPriceFilter.value = 'all';
    selectedPrepTimeFilter.value = 'all';
    selectedSortOption.value = 'none';
  }

  // Create category dynamically
  Future<void> createCategory(String name, {String? imagePath}) async {
    if (name.trim().isEmpty) return;

    isCategoriesLoading.value = true;
    final result = await _createCategoryUseCase(CreateCategoryParams(name: name.trim(), imagePath: imagePath));
    result.fold(
      (failure) {
        AppErrorHandler.showFailure(
          failure: failure,
          title: 'Create Category Failed',
        );
      },
      (newCategory) {
        categories.add(newCategory);
        selectedCategoryId.value = newCategory['id'] as String?;
        AppSnackBar.success('Category "$name" created successfully.');
      },
    );
    isCategoriesLoading.value = false;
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
        // Success: feedback snackbar
        AppSnackBar.success('Availability updated successfully.');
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
