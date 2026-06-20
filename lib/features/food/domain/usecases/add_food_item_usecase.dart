import 'package:dartz/dartz.dart';
import 'package:foodie_admin/core/error/app_failure.dart';
import 'package:foodie_admin/core/usecases/usecase.dart';
import 'package:foodie_admin/features/food/domain/repositories/food_repository.dart';

class AddFoodItemUseCase implements UseCase<Map<String, dynamic>, AddFoodItemParams> {
  final FoodRepository repository;

  AddFoodItemUseCase(this.repository);

  @override
  Future<Either<AppFailure, Map<String, dynamic>>> call(AddFoodItemParams params) {
    return repository.addFoodItem(
      item: params.item,
      imagePaths: params.imagePaths,
    );
  }
}

class AddFoodItemParams {
  final Map<String, dynamic> item;
  final List<String>? imagePaths;

  AddFoodItemParams({required this.item, this.imagePaths});
}
