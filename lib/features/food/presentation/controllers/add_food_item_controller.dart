import 'package:flutter/material.dart';
import 'package:foodie_admin/core/error/app_error_handler.dart';
import 'package:foodie_admin/core/usecases/usecase.dart';
import 'package:foodie_admin/core/utils/app_snackbar.dart';
import 'package:foodie_admin/core/utils/logger.dart';
import 'package:foodie_admin/features/dashboard/presentation/controllers/dashboard_controller.dart';
import 'package:foodie_admin/features/food/domain/usecases/add_food_item_usecase.dart';
import 'package:foodie_admin/features/food/domain/usecases/create_category_usecase.dart';
import 'package:foodie_admin/features/food/domain/usecases/fetch_categories_usecase.dart';
import 'package:foodie_admin/features/food/presentation/controllers/food_list_controller.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AddFoodItemController extends GetxController {
  final FetchCategoriesUseCase _fetchCategoriesUseCase;
  final CreateCategoryUseCase _createCategoryUseCase;
  final AddFoodItemUseCase _addFoodItemUseCase;

  AddFoodItemController({
    required FetchCategoriesUseCase fetchCategoriesUseCase,
    required CreateCategoryUseCase createCategoryUseCase,
    required AddFoodItemUseCase addFoodItemUseCase,
  })  : _fetchCategoriesUseCase = fetchCategoriesUseCase,
        _createCategoryUseCase = createCategoryUseCase,
        _addFoodItemUseCase = addFoodItemUseCase;

  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();
  final prepTimeController = TextEditingController(text: '15');

  final categories = <Map<String, dynamic>>[].obs;
  final selectedCategoryId = RxnString();
  final imagePaths = <String>[].obs;

  final isVeg = true.obs;
  final isAvailable = true.obs;
  final isLoading = false.obs;
  final isCategoriesLoading = false.obs;

  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    loadCategories();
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
        if (categories.isNotEmpty && selectedCategoryId.value == null) {
          selectedCategoryId.value = categories.first['id'] as String?;
        }
      },
    );
    isCategoriesLoading.value = false;
  }

  Future<void> pickImage(ImageSource source) async {
    try {
      if (source == ImageSource.gallery) {
        final List<XFile> pickedFiles = await _picker.pickMultiImage(
          imageQuality: 85,
          maxWidth: 800,
        );
        if (pickedFiles.isNotEmpty) {
          imagePaths.addAll(pickedFiles.map((file) => file.path));
        }
      } else {
        final XFile? pickedFile = await _picker.pickImage(
          source: source,
          imageQuality: 85,
          maxWidth: 800,
        );
        if (pickedFile != null) {
          imagePaths.add(pickedFile.path);
        }
      }
    } catch (e) {
      AppSnackBar.error('Failed to pick image: $e', title: 'Image Picker Error');
      AppLogger.e(e.toString());
    }
  }

  void removeImage(int index) {
    if (index >= 0 && index < imagePaths.length) {
      imagePaths.removeAt(index);
    }
  }

  Future<void> createCategory(String name) async {
    if (name.trim().isEmpty) return;

    isLoading.value = true;
    final result = await _createCategoryUseCase(CreateCategoryParams(name: name.trim()));
    result.fold(
      (failure) {
        AppErrorHandler.showFailure(
          failure: failure,
          title: 'Create Category Failed',
        );
        AppLogger.e("Create Category Failed${failure.message}");
      },
      (newCategory) {
        categories.add(newCategory);
        selectedCategoryId.value = newCategory['id'] as String?;
        AppSnackBar.success('Category "$name" created successfully.');
      },
    );
    isLoading.value = false;
  }

  Future<void> saveFoodItem() async {
    if (!formKey.currentState!.validate()) return;
    if (selectedCategoryId.value == null) {
      AppSnackBar.warning(
        'Please select or create a category first.',
        title: 'Validation Error',
      );
      return;
    }

    isLoading.value = true;

    final item = {
      'category_id': selectedCategoryId.value,
      'name': nameController.text.trim(),
      'description': descriptionController.text.trim(),
      'price': double.tryParse(priceController.text) ?? 0.0,
      'is_veg': isVeg.value,
      'is_available': isAvailable.value,
      'preparation_time': int.tryParse(prepTimeController.text) ?? 15,
    };

    final result = await _addFoodItemUseCase(
      AddFoodItemParams(
        item: item,
        imagePaths: imagePaths.toList(),
      ),
    );

    result.fold(
      (failure) {
        AppErrorHandler.showFailure(
          failure: failure,
          title: 'Save Failed',
        );
      },
      (createdItem) async {
        clearForm();
        AppSnackBar.success('Food item added successfully!');

        try {
          final addedItemId = createdItem['id'] as String?;
          if (addedItemId != null) {
            // Find or instantiate list controller
            final listController = Get.find<FoodListController>();

            // Reload list items to include the new one
            await listController.loadFoodItems();

            // Clear category filter so the item is visible
            listController.selectCategory(null);

            // Highlight the item
            listController.highlightItem(addedItemId);

            // Change tab to menu list (index 1)
            Get.find<DashboardController>().changeTab(1);
          }
        } catch (e) {
          // Fallback if controller isn't registered yet or something fails
          Get.find<DashboardController>().changeTab(1);
        }
      },
    );

    isLoading.value = false;
  }

  void clearForm() {
    nameController.clear();
    descriptionController.clear();
    priceController.clear();
    prepTimeController.text = '15';
    imagePaths.clear();
    isVeg.value = true;
    isAvailable.value = true;
    if (categories.isNotEmpty) {
      selectedCategoryId.value = categories.first['id'] as String?;
    } else {
      selectedCategoryId.value = null;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    descriptionController.dispose();
    priceController.dispose();
    prepTimeController.dispose();
    super.onClose();
  }
}
