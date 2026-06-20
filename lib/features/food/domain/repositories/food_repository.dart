import 'package:dartz/dartz.dart';
import 'package:foodie_admin/core/error/app_failure.dart';

abstract class FoodRepository {
  Future<Either<AppFailure, List<Map<String, dynamic>>>> fetchCategories();
  Future<Either<AppFailure, Map<String, dynamic>>> createCategory(String name);
  Future<Either<AppFailure, Map<String, dynamic>>> addFoodItem({
    required Map<String, dynamic> item,
    String? imagePath,
  });
  Future<Either<AppFailure, List<Map<String, dynamic>>>> fetchFoodItems();
  Future<Either<AppFailure, void>> updateFoodItemAvailability(String id, bool isAvailable);
}
