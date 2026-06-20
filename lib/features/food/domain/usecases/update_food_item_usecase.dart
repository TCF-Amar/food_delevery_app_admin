import 'package:dartz/dartz.dart';
import 'package:foodie_admin/core/error/app_failure.dart';
import 'package:foodie_admin/core/usecases/usecase.dart';
import 'package:foodie_admin/features/food/domain/repositories/food_repository.dart';

class UpdateFoodItemUseCase implements UseCase<Map<String, dynamic>, UpdateFoodItemParams> {
  final FoodRepository repository;

  UpdateFoodItemUseCase(this.repository);

  @override
  Future<Either<AppFailure, Map<String, dynamic>>> call(UpdateFoodItemParams params) {
    return repository.updateFoodItem(
      id: params.id,
      item: params.item,
      imagePaths: params.imagePaths,
      originalImageUrls: params.originalImageUrls,
    );
  }
}

class UpdateFoodItemParams {
  final String id;
  final Map<String, dynamic> item;
  final List<String>? imagePaths;
  final List<String>? originalImageUrls;

  UpdateFoodItemParams({
    required this.id,
    required this.item,
    this.imagePaths,
    this.originalImageUrls,
  });
}
