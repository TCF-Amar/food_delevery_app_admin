import 'package:dartz/dartz.dart';
import 'package:foodie_admin/core/error/app_failure.dart';

abstract class FoodRepository {
  Future<Either<AppFailure, List<Map<String, dynamic>>>> fetchCategories();
  Future<Either<AppFailure, Map<String, dynamic>>> createCategory(String name, {String? imagePath});
  Future<Either<AppFailure, Map<String, dynamic>>> addFoodItem({
    required Map<String, dynamic> item,
    List<String>? imagePaths,
  });
  Future<Either<AppFailure, List<Map<String, dynamic>>>> fetchFoodItems();
  Future<Either<AppFailure, void>> updateFoodItemAvailability(String id, bool isAvailable);
  Future<Either<AppFailure, Map<String, dynamic>>> updateFoodItem({
    required String id,
    required Map<String, dynamic> item,
    List<String>? imagePaths,
    List<String>? originalImageUrls,
  });
}
