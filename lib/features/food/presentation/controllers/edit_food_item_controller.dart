import 'package:flutter/material.dart';
import 'package:foodie_admin/core/error/app_error_handler.dart';
import 'package:foodie_admin/core/usecases/usecase.dart';
import 'package:foodie_admin/core/utils/app_snackbar.dart';
import 'package:foodie_admin/core/utils/logger.dart';
import 'package:foodie_admin/features/food/domain/usecases/create_category_usecase.dart';
import 'package:foodie_admin/features/food/domain/usecases/fetch_categories_usecase.dart';
import 'package:foodie_admin/features/food/domain/usecases/update_food_item_usecase.dart';
import 'package:foodie_admin/features/food/presentation/controllers/food_list_controller.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditFoodItemController extends GetxController {
  final FetchCategoriesUseCase _fetchCategoriesUseCase;
  final CreateCategoryUseCase _createCategoryUseCase;
  final UpdateFoodItemUseCase _updateFoodItemUseCase;

  EditFoodItemController({
    required FetchCategoriesUseCase fetchCategoriesUseCase,
    required CreateCategoryUseCase createCategoryUseCase,
    required UpdateFoodItemUseCase updateFoodItemUseCase,
  })  : _fetchCategoriesUseCase = fetchCategoriesUseCase,
        _createCategoryUseCase = createCategoryUseCase,
        _updateFoodItemUseCase = updateFoodItemUseCase;

  final formKey = GlobalKey<FormState>();

  late String itemId;

  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();
  final prepTimeController = TextEditingController();

  final categories = <Map<String, dynamic>>[].obs;
  final selectedCategoryId = RxnString();
  
  // Existing remote image URLs
  final originalImageUrls = <String>[].obs;
  // Selected new local image paths
  final newImagePaths = <String>[].obs;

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

  void initializeWithItem(Map<String, dynamic> item) {
    itemId = item['id'] as String;
    nameController.text = item['name'] as String? ?? '';
    descriptionController.text = item['description'] as String? ?? '';
    priceController.text = (item['price'] as num? ?? 0.0).toStringAsFixed(0);
    prepTimeController.text = (item['preparation_time'] as num? ?? 15).toString();
    selectedCategoryId.value = item['category_id'] as String?;
    
    // Parse existing images
    originalImageUrls.clear();
    final String? rawUrl = item['image_url'] as String?;
    if (rawUrl != null && rawUrl.trim().isNotEmpty) {
      originalImageUrls.addAll(rawUrl.split(',').where((url) => url.isNotEmpty));
    }
    
    newImagePaths.clear();
    isVeg.value = item['is_veg'] as bool? ?? true;
    isAvailable.value = item['is_available'] as bool? ?? true;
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

  Future<void> pickImage(ImageSource source) async {
    try {
      if (source == ImageSource.gallery) {
        final List<XFile> pickedFiles = await _picker.pickMultiImage(
          imageQuality: 85,
          maxWidth: 800,
        );
        if (pickedFiles.isNotEmpty) {
          newImagePaths.addAll(pickedFiles.map((file) => file.path));
        }
      } else {
        final XFile? pickedFile = await _picker.pickImage(
          source: source,
          imageQuality: 85,
          maxWidth: 800,
        );
        if (pickedFile != null) {
          newImagePaths.add(pickedFile.path);
        }
      }
    } catch (e) {
      AppSnackBar.error('Failed to pick image: $e', title: 'Image Picker Error');
      AppLogger.e(e.toString());
    }
  }

  void removeOriginalImage(int index) {
    if (index >= 0 && index < originalImageUrls.length) {
      originalImageUrls.removeAt(index);
    }
  }

  void removeNewImage(int index) {
    if (index >= 0 && index < newImagePaths.length) {
      newImagePaths.removeAt(index);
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
      },
      (newCategory) {
        categories.add(newCategory);
        selectedCategoryId.value = newCategory['id'] as String?;
        AppSnackBar.success('Category "$name" created successfully.');
      },
    );
    isLoading.value = false;
  }


  Future<void> updateDetails() async {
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
      // We will pass the original image URLs to the usecase/repository so it can merge them.
    };

    final result = await _updateFoodItemUseCase(
      UpdateFoodItemParams(
        id: itemId,
        item: item,
        imagePaths: newImagePaths.toList(),
        originalImageUrls: originalImageUrls.toList(),
      ),
    );

    result.fold(
      (failure) {
        AppErrorHandler.showFailure(
          failure: failure,
          title: 'Update Failed',
        );
      },
      (updatedItem) async {
        AppSnackBar.success('Food item updated successfully!');
        
        try {
          final listController = Get.find<FoodListController>();
          await listController.loadFoodItems();
        } catch (e) {
          AppLogger.e('Failed to reload list: $e');
        }

        Get.back();
      },
    );

    isLoading.value = false;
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
